From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Fri, 26 Jun 2026 23:28:38 +0000
Message-ID: <533376.c4814090926@nixpkgs.nixlore.dev>
In-Reply-To: <533376@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#issuecomment-4814090926
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm minded to merge this and see whether workflow/job time changes and how effectively it handles `meta.problems` in practice.

Early performance seems reasonable.

I haven't looked for PR runs where the base branch definitely includes this PR, but just selecting a few recent runs' total times at random:
- [5m40s](https://github.com/NixOS/nixpkgs/actions/runs/28268625366?pr=535836)\*
- [5m40s](https://github.com/NixOS/nixpkgs/actions/runs/28269609535?pr=141128)
- [6m10s](https://github.com/NixOS/nixpkgs/actions/runs/28270507866?pr=141136)
- [6m20s](https://github.com/NixOS/nixpkgs/actions/runs/28269799742?pr=141132)

\* This run definitely used this PR
