From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:23:55 +0000
Message-ID: <463237.rc2543113524@nixpkgs.nixlore.dev>
In-Reply-To: <463237.r3484165002@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.r3484165002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543113524
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher/package.nix b/pkgs/by-name/pr/projtlauncher/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  additionalPrograms ? [ ],
> +  controllerSupport ? stdenv.hostPlatform.isLinux,
> +  gamemodeSupport ? stdenv.hostPlatform.isLinux,
> +  jdks ? [
> +    jdk21
> +    jdk17
> +    jdk8
> +  ],

What are you trying to do here? AFAIU you're adding all of them as dependencies. Why?
