From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config-lsp: init at 0.3.4
Date: Sun, 27 Jul 2025 07:19:18 +0000
Message-ID: <428713.rc2233813385@nixpkgs.nixlore.dev>
In-Reply-To: <428713.patch.aee3fb3085fc@nixpkgs.nixlore.dev>
References: <428713@nixpkgs.nixlore.dev> <428713.patch.aee3fb3085fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428713#discussion_r2233813385
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/config-lsp/package.nix b/pkgs/by-name/co/config-lsp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +buildGoModule rec {
> +  pname = "config-lsp";
> +  version = "0.3.2";
> +
> +  src =
> +    fetchFromGitea {

Why Gitea, if that repo is set as a mirror of a Github one?
