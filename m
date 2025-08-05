From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 05 Aug 2025 16:22:45 +0000
Message-ID: <427460.c3155805716@nixpkgs.nixlore.dev>
In-Reply-To: <427460@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#issuecomment-3155805716
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange CI failure here.

https://github.com/NixOS/nixpkgs/actions/runs/16754575116/job/47433571147?pr=427460

> Unhandled error: Error: Could not find a push.yml workflow run for be2b8ea3d483604d3cd874aded945807a2594338.

That commit is part of https://github.com/NixOS/nixpkgs/pull/430904, and CI never ran against that specific commit because it was pushed together with a later commit.

I'm not sure why _this_ PR's eval is looking for a workflow run for an entirely unrelated commit, though?
