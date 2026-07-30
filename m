From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordle-cli: init at 1.0.9
Date: Thu, 30 Jul 2026 01:58:09 +0000
Message-ID: <520839.rc3679361271@nixpkgs.nixlore.dev>
In-Reply-To: <520839.patch.3be085c158db@nixpkgs.nixlore.dev>
References: <520839@nixpkgs.nixlore.dev> <520839.patch.3be085c158db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520839#discussion_r3679361271
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordle-cli/package.nix b/pkgs/by-name/wo/wordle-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "wordle-cli";
> +  version = "1.0.9";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

iirc `buildGoModule` already sets `strictDeps = true`, but not a huge deal
