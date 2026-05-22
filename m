From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cataclysm-dda: cleanup and version bump
Date: Fri, 22 May 2026 13:42:35 +0000
Message-ID: <522092.rc3288795510@nixpkgs.nixlore.dev>
In-Reply-To: <522092.patch.381f2ab87456@nixpkgs.nixlore.dev>
References: <522092@nixpkgs.nixlore.dev> <522092.patch.381f2ab87456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522092#discussion_r3288795510
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix

My understanding is that 0.I is still in pre-release (see [upstream issue](https://github.com/CleverRaven/Cataclysm-DDA/issues/81649)). We should not move `cataclysm-dda` to it until upstream does a stable release with it, though I could see us building this as a separate package (`cataclysm-dda-prerelease` or even `cataclysm-dda_0_I`)
