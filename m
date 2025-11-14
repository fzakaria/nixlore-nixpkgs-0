From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: Add version regression checks + fix regressions
Date: Fri, 14 Nov 2025 21:33:25 +0000
Message-ID: <461637.rc2529005725@nixpkgs.nixlore.dev>
In-Reply-To: <461637.patch.510cc6fe95d9@nixpkgs.nixlore.dev>
References: <461637@nixpkgs.nixlore.dev> <461637.patch.510cc6fe95d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461637#discussion_r2529005725
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-ruby-packages b/maintainers/scripts/update-ruby-packages
> @@ -1,16 +1,61 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p bundler bundix
> +#!nix-shell -i bash -p bundler bundix nixfmt
> +# shellcheck shell=bash

Nit: You could rename the file to have a `bash` extension, then you wouldn't need this line.
