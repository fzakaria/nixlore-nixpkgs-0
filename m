From: "alikindsys" <alikindsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etterna: fix replay directory
Date: Sun, 25 Jan 2026 02:56:57 +0000
Message-ID: <483528.rc2724800957@nixpkgs.nixlore.dev>
In-Reply-To: <483528.r3703116093@nixpkgs.nixlore.dev>
References: <483528@nixpkgs.nixlore.dev> <483528.r3703116093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483528#discussion_r2724800957
X-GitHub-Login: alikindsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/0002-change-replay-dirs.patch b/pkgs/by-name/et/etterna/0002-change-replay-dirs.patch
> @@ -0,0 +1,85 @@
> [...]
> + 		if (useReprioritizedNoterows) {
> + 			if (!GenerateInputData()) {
> +@@ -2900,7 +2900,7 @@ Replay::GenerateInputData() -> bool
> + 			evt.nearestTapNoterow = noterow;
> + 			evt.offsetFromNearest = offset;
> + 			evt.songPositionSeconds = positionSeconds;
> +-
> ++

Same with those
