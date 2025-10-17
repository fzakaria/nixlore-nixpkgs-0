From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] love: fix darwin runtime issues
Date: Fri, 17 Oct 2025 16:15:49 +0000
Message-ID: <452947.c3416224371@nixpkgs.nixlore.dev>
In-Reply-To: <452947@nixpkgs.nixlore.dev>
References: <452947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452947#issuecomment-3416224371
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This test](https://github.com/NixOS/nixpkgs/actions/runs/18596866886/job/53025278858?pr=452947) failed. Look like a network timeout:
```
...
RequestError [HttpError]: fetch failed
    at /home/runner/work/_actions/actions/github-script/ed597411d8f924073f98dfc5c65a23a2325f34cd/dist/index.js:9561:11
    at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
    at async module.exports (/home/runner/work/nixpkgs/nixpkgs/ci/github-script/prepare.js:10:7) {
  status: 500,
...
  ```
  
I can't re-trigger the workflow. Closing this PR, making another.
