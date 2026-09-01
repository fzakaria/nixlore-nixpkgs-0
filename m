From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script: convert to ES modules
Date: Tue, 01 Sep 2026 00:58:54 +0000
Message-ID: <558135.c5486934411@nixpkgs.nixlore.dev>
In-Reply-To: <558135@nixpkgs.nixlore.dev>
References: <558135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558135#issuecomment-5486934411
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 related?
```
Run actions/github-script@3a2844b7e9c422d3c10d287c895573f7108da1b3
Updating reservoir to: 13998
Notice: Processed 1 PRs, 0 Issues, made 2 API requests and downloaded 0 artifacts.
ReferenceError: __dirname is not defined
    at file:///home/runner/work/nixpkgs/nixpkgs/trusted/ci/github-script/commits.js:163:9
    at process.processTicksAndRejections (node:internal/process/task_queues:104:5)
    at async default (file:///home/runner/work/nixpkgs/nixpkgs/trusted/ci/github-script/withRateLimit.js:57:5)
    at async default (file:///home/runner/work/nixpkgs/nixpkgs/trusted/ci/github-script/commits.js:10:3)
    at async eval (eval at callAsyncFunction (/home/runner/work/_actions/actions/github-script/3a2844b7e9c422d3c10d287c895573f7108da1b3/dist/index.js:64949:16), <anonymous>:5:1)
    at async main (/home/runner/work/_actions/actions/github-script/3a2844b7e9c422d3c10d287c895573f7108da1b3/dist/index.js:65100:20)
Error: Unhandled error: ReferenceError: __dirname is not defined
```
https://github.com/NixOS/nixpkgs/actions/runs/33456587155/job/99697833481
