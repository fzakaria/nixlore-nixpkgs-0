From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 00:29:41 +0000
Message-ID: <534075.rc3449298964@nixpkgs.nixlore.dev>
In-Reply-To: <534075.patch.905b7c688468@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.patch.905b7c688468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3449298964
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmtime_36/package.nix b/pkgs/by-name/wa/wasmtime_36/package.nix
> @@ -0,0 +1,6 @@
> +{ wasmtime }:
> +
> +# NOTE: LTS Version EOL August 20 2027

Decided to add an inline note here about the EOL date to make it easier to track / remember / spot.
