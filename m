From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema-cli: 0.32.0 -> 0.32.1
Date: Tue, 12 Aug 2025 17:08:05 +0000
Message-ID: <433116.c3180248647@nixpkgs.nixlore.dev>
In-Reply-To: <433116@nixpkgs.nixlore.dev>
References: <433116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433116#issuecomment-3180248647
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some workflows appear to be failed as
```
Error: Could not find a push.yml workflow run for 878c71d04cbe264c63b8d89f2f7d38757847cbf9.
    at eval (eval at callAsyncFunction (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35424:16), <anonymous>:15:9)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
Error: Unhandled error: Error: Could not find a push.yml workflow run for 878c71d04cbe264c63b8d89f2f7d38757847cbf9.
    at async main (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35522:20)
```
Is this related to https://www.githubstatus.com/incidents/9rfydl2xdqqj?
