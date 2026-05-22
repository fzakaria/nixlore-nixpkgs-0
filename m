From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cataclysm-dda: cleanup and version bump
Date: Fri, 22 May 2026 15:58:04 +0000
Message-ID: <522092.rc3289622009@nixpkgs.nixlore.dev>
In-Reply-To: <522092.rc3289066362@nixpkgs.nixlore.dev>
References: <522092@nixpkgs.nixlore.dev> <522092.rc3289066362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522092#discussion_r3289622009
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix

I haven't been able to figure out how to get `nix-update` to pick the latest from upstream's `0.H-branch`, while picking the version number from the corresponding tag. I think to automate it, we'd need more complex logic in an update script.
