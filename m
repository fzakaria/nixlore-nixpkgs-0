From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mnemon: init at 0.2.14
Date: Sun, 16 Aug 2026 06:02:07 +0000
Message-ID: <552871.rc3791090836@nixpkgs.nixlore.dev>
In-Reply-To: <552871.patch.7b6ecb28609a@nixpkgs.nixlore.dev>
References: <552871@nixpkgs.nixlore.dev> <552871.patch.7b6ecb28609a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552871#discussion_r3791090836
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnemon/package.nix b/pkgs/by-name/mn/mnemon/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "mnemon";
> +  version = "0.1.3";

Latest version is [0.2.3](https://github.com/mnemon-dev/mnemon/releases) Please bumb that
