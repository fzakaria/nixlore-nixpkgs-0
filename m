From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swww: rename to awww, 0.11.2 -> 0.12.0
Date: Sat, 08 Nov 2025 21:24:53 +0000
Message-ID: <459649.rc2507183824@nixpkgs.nixlore.dev>
In-Reply-To: <459649.rc2506553209@nixpkgs.nixlore.dev>
References: <459649@nixpkgs.nixlore.dev> <459649.rc2506553209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459649#discussion_r2507183824
X-GitHub-Login: Gliczy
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

Yes, it would make more sense. I'm marking this PR as draft until a new tag is pushed.
