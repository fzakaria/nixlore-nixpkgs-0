From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaperglot-cli: 0-unstable-2025-08-11 -> 1.1.0
Date: Tue, 12 Aug 2025 17:07:25 +0000
Message-ID: <433132.c3180246718@nixpkgs.nixlore.dev>
In-Reply-To: <433132@nixpkgs.nixlore.dev>
References: <433132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433132#issuecomment-3180246718
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some workflows appear to be failed as
```
Error: Could not find a push.yml workflow run for d3e88c1f72a3bb1f7b9dbe809805b9ec9543b3a5.
    at eval (eval at callAsyncFunction (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35424:16), <anonymous>:15:9)
    at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
    at async main (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35522:20)
```
Is this related to https://www.githubstatus.com/incidents/9rfydl2xdqqj?
