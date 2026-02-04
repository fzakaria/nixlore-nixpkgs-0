From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Wed, 04 Feb 2026 08:43:32 +0000
Message-ID: <485821.rc2762844674@nixpkgs.nixlore.dev>
In-Reply-To: <485821.rc2759617051@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev> <485821.rc2759617051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#discussion_r2762844674
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selinux-sandbox/package.nix b/pkgs/by-name/se/selinux-sandbox/package.nix
> @@ -43,29 +41,36 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>    propagatedBuildInputs = [
> -    pygobject3
> +    python3.pkgs.pygobject3
>      selinux-python
>    ];
> +  pythonPath = [
> +    python3.pkgs.libselinux.py

Fixed.
