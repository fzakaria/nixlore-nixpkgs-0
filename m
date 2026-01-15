From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: migrate from tensorflow to ai-edge-litert
Date: Thu, 15 Jan 2026 02:25:11 +0000
Message-ID: <480163.rc2692736944@nixpkgs.nixlore.dev>
In-Reply-To: <480163.patch.6259a4d1da7d@nixpkgs.nixlore.dev>
References: <480163@nixpkgs.nixlore.dev> <480163.patch.6259a4d1da7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480163#discussion_r2692736944
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ai-edge-litert/default.nix b/pkgs/development/python-modules/ai-edge-litert/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  # optional-dependencies
> +  lark,
> +  ml-dtypes
> +}:
> +
> +let
> +  release = builtins.fromJSON (builtins.readFile ./releases.json);

release.json
