From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jolt: init at 0.8.26
Date: Sun, 15 Nov 2026 18:48:32 +0000
Message-ID: <587409.rc4579703739@nixpkgs.nixlore.dev>
In-Reply-To: <587409.patch.4525f3247f9c@nixpkgs.nixlore.dev>
References: <587409@nixpkgs.nixlore.dev> <587409.patch.4525f3247f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587409#discussion_r4579703739
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jolt/package.nix b/pkgs/by-name/jo/jolt/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  ncurses,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "jolt";
> +  version = "0.8.26";
> +  __structuredAttrs = true;

I personally find it better so make `version` and `src` as close to each other as possible. Put this one near `strictDeps`.
