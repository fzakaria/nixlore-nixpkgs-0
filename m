From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sisco.lv2: drop
Date: Wed, 27 Aug 2025 16:24:31 +0000
Message-ID: <436947.rc2304567363@nixpkgs.nixlore.dev>
In-Reply-To: <436947.patch.0d2ad193e62c@nixpkgs.nixlore.dev>
References: <436947@nixpkgs.nixlore.dev> <436947.patch.0d2ad193e62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436947#discussion_r2304567363
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4176,8 +4176,6 @@ with pkgs;
>    # aka., pgp-tools
>    simplescreenrecorder = libsForQt5.callPackage ../applications/video/simplescreenrecorder { };
>  
> -  sisco.lv2 = callPackage ../applications/audio/sisco.lv2 { };

this probably never worked properly, because `pkgs.sisco` would be a set, where `{ lv2 = <package>; }` :laughing:
