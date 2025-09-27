From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at 0.0.328
Date: Sat, 27 Sep 2025 11:25:47 +0000
Message-ID: <446186.rc2384090511@nixpkgs.nixlore.dev>
In-Reply-To: <446186@nixpkgs.nixlore.dev>
References: <446186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446186#discussion_r2384090511
X-GitHub-Login: xiaoxiangmoe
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

maybe use full name `github-copilot-cli`?
gh-copilot-cli seems like a extension about `gh` cli
