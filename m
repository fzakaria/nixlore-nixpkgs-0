From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: update supported platforms
Date: Wed, 13 Aug 2025 13:32:13 +0000
Message-ID: <433283.rc2273485933@nixpkgs.nixlore.dev>
In-Reply-To: <433283.patch.ec7268aa6452@nixpkgs.nixlore.dev>
References: <433283@nixpkgs.nixlore.dev> <433283.patch.ec7268aa6452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433283#discussion_r2273485933
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -353,6 +353,7 @@ let
>                isSparc
>              ]

Why add another list instead of using the existing one?
