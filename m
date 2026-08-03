From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indilib: 2.2.0 -> 2.2.4.2; indi-3rdparty: 2.2.0 -> 2.2.4
Date: Mon, 03 Aug 2026 23:14:21 +0000
Message-ID: <548533.rc3708313549@nixpkgs.nixlore.dev>
In-Reply-To: <548533.patch.44960af248d1@nixpkgs.nixlore.dev>
References: <548533@nixpkgs.nixlore.dev> <548533.patch.44960af248d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548533#discussion_r3708313549
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
> @@ -23,35 +27,40 @@
> [...]
> +
>    nativeBuildInputs = [
>      cmake
> +    pkg-config
>    ];
>  
>    nativeInstallCheckInputs = [
> -    versionCheckHook

is this removal intentional? why?
