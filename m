From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-freeze: Init at 0.2.2
Date: Sat, 08 Nov 2025 23:33:45 +0000
Message-ID: <455648.rc2507360485@nixpkgs.nixlore.dev>
In-Reply-To: <455648.rc2483450230@nixpkgs.nixlore.dev>
References: <455648@nixpkgs.nixlore.dev> <455648.rc2483450230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455648#discussion_r2507360485
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-freeze/package.nix b/pkgs/by-name/go/go-freeze/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "go-freeze";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "charmbracelet";
> +    repo = "freeze";
> +    rev = "80921ba68140be487382d91b40545ce9044a31b8";

Woot, GitHubs be playing nice again!

... I've squashed commits and force pushed, now all's that needs be done (as far as I know) is sorting out why `installHook` ain't getting triggered
