From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dash-mpd-cli:_0.2.33_=E2=86=92_0.2.34?=
Date: Sat, 25 Jul 2026 13:44:29 +0000
Message-ID: <545445.rc3650262424@nixpkgs.nixlore.dev>
In-Reply-To: <545445.patch.b78282c8c4c2@nixpkgs.nixlore.dev>
References: <545445@nixpkgs.nixlore.dev> <545445.patch.b78282c8c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545445#discussion_r3650262424
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
> @@ -25,19 +25,21 @@ let
> [...]
>    };
>  
> -  cargoHash = "sha256-MmZwiH1Qzb5MiwhEYsCVo4xD5YmJ+mObpkgc6J0sfuw=";
> +  cargoHash = "sha256-9HDpgff+JJY2qIo6Pl96c1wrTP0/j7ikgiG0lU4Nt88=";
>  
>    __structuredAttrs = true;
>  
> +  env.RUSTFLAGS = "--cfg reqwest_unstable";

Could you add a comment explaining why this is needed?
