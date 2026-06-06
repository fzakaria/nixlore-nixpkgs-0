From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Sat, 06 Jun 2026 17:39:15 +0000
Message-ID: <487046.rc3367958392@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.d4f73d9f235f@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.d4f73d9f235f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3367958392
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
>      pnpm
>    ]
>    ++ lib.optionals isLinux [
> +    pnpmBuildHook

I'm surprised this is Linux only... It replaces buildPhase commands that are not Linux only.
