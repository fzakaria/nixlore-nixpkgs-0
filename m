From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at 0.0.328
Date: Sat, 27 Sep 2025 15:52:33 +0000
Message-ID: <446186.rc2384223995@nixpkgs.nixlore.dev>
In-Reply-To: <446186.rc2384090511@nixpkgs.nixlore.dev>
References: <446186@nixpkgs.nixlore.dev> <446186.rc2384090511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446186#discussion_r2384223995
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-copilot-cli/package.nix b/pkgs/by-name/gh/gh-copilot-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildNpmPackage,
> +  fetchzip,
> +  nodejs_22,
> +  nix-update-script,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "gh-copilot-cli";

I agree, but I noticed `github-copilot-cli` has been used previously and is in the list of deprecated aliases. Not really sure if that means it shouldn't be used or if we can delete the throw and safely use the name
