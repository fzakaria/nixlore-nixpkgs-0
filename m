From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mktemp: 1.7 -> unstable-2025-06-12
Date: Sat, 21 Feb 2026 19:06:01 +0000
Message-ID: <490059.rc2836482005@nixpkgs.nixlore.dev>
In-Reply-To: <490059.patch.45fd8bc6cb2e@nixpkgs.nixlore.dev>
References: <490059@nixpkgs.nixlore.dev> <490059.patch.45fd8bc6cb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490059#discussion_r2836482005
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mktemp/package.nix b/pkgs/by-name/mk/mktemp/package.nix
> @@ -39,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
>      mainProgram = "mktemp";
>      homepage = "https://www.mktemp.org";
>      license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ armeenm ];

Split out package adoption to a separate commit.
