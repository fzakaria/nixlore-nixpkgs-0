From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cataclysm-dda: cleanup and version bump
Date: Fri, 22 May 2026 14:25:49 +0000
Message-ID: <522092.rc3289066362@nixpkgs.nixlore.dev>
In-Reply-To: <522092.patch.381f2ab87456@nixpkgs.nixlore.dev>
References: <522092@nixpkgs.nixlore.dev> <522092.patch.381f2ab87456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522092#discussion_r3289066362
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix

As written, this updates to the latest `cdda-experimental` release. 

Upstream CI tags a new release (Git tag and Github pre-release) every time it builds from master. We have `cataclysm-dda-git` to represent upstream master, but even there it is not desirable to open a PR to Nixpkgs every couple of hours, when upstream tags a new pre-release.
