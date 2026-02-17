From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper: 2.7 -> 2.7-unstable-2026-01-13
Date: Tue, 17 Feb 2026 11:28:28 +0000
Message-ID: <490654.rc2816539136@nixpkgs.nixlore.dev>
In-Reply-To: <490654.patch.dfee54315aab@nixpkgs.nixlore.dev>
References: <490654@nixpkgs.nixlore.dev> <490654.patch.dfee54315aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490654#discussion_r2816539136
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
> @@ -10,22 +10,24 @@
> [...]
>  
>    nativeBuildInputs = [
>      gobject-introspection
>      wrapGAppsHook3
>    ];
>  
> -  build-system = with python3Packages; [ setuptools ];
> +  build-system = with python3Packages; [

Please revert this as it's not necessary.
