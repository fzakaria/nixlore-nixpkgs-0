From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swww: rename to awww, 0.11.2 -> 0.12.0
Date: Sat, 08 Nov 2025 09:20:18 +0000
Message-ID: <459649.rc2506553209@nixpkgs.nixlore.dev>
In-Reply-To: <459649.patch.1be82e25dd70@nixpkgs.nixlore.dev>
References: <459649@nixpkgs.nixlore.dev> <459649.patch.1be82e25dd70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459649#discussion_r2506553209
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awww/package.nix b/pkgs/by-name/aw/awww/package.nix
> @@ -14,12 +14,13 @@
> [...]
> -  src = fetchFromGitHub {
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
>      owner = "LGFae";
> -    repo = "swww";
> +    repo = "awww";
>      tag = "v${finalAttrs.version}";
>      hash = "sha256-X2ptpXRo6ps5RxDe5RS7qfTaHWqBbBNw/aSdC2tzUG8=";

Maybe we should wait for the next release, so the binary names would also be renamed?
