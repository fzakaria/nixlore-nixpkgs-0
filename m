From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite: package overhaul, modernization
Date: Sun, 29 Nov 2026 16:26:00 +0000
Message-ID: <586838.rc4732190931@nixpkgs.nixlore.dev>
In-Reply-To: <586838.rc4732079538@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev> <586838.rc4732079538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838#discussion_r4732190931
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
> @@ -1,96 +1,145 @@
> [...]
> -  buildFHSEnv,
> +  stdenvNoCC,
>    fetchurl,
> -  jdk,
> +  jre,
> +  copyDesktopItems,
> +  makeBinaryWrapper,
> +  makeShellWrapper,

thank's for realizing that, I used the ShellWrapper for debugging and forgot to change it back, fixed now
