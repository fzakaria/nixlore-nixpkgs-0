From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/labeler: do not auto-tag backports for backport
Date: Fri, 19 Dec 2025 17:48:57 +0000
Message-ID: <472196.c3675978662@nixpkgs.nixlore.dev>
In-Reply-To: <472196@nixpkgs.nixlore.dev>
References: <472196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472196#issuecomment-3675978662
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why didn't the autolabeler trigger against master?

`.github/labeler-no-sync.yml` is not itself listed in `.github/labeler-no-sync.yml` 😁 

https://github.com/NixOS/nixpkgs/blob/e30855a4d4bdd17e496f3d375064a181bc42d822/.github/labeler-no-sync.yml#L25-L43

Does the labeller actually refer to the base branch's `.github/labeler-no-sync.yml` file or does it always use `master`? I'm guessing from the conflicts, that this file hasn't been kept in sync with master in some time.
