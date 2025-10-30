From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Thu, 30 Oct 2025 15:08:24 +0000
Message-ID: <451380.rc2478485374@nixpkgs.nixlore.dev>
In-Reply-To: <451380.patch.969bd4539c2c@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.patch.969bd4539c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2478485374
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -3,63 +3,41 @@
> [...]
>      setuptools
> -    wheel
> +    pip
>    ];
>  
>    nativeBuildInputs = [
>      gobject-introspection
>      wrapGAppsHook4

Wait, is `wrapGAppsHook4` actually still required? Adwaita is no longer a build input, and `dontWrapGApps` is set too...
