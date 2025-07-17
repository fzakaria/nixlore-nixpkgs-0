From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcping-rs: init at 1.2.18
Date: Thu, 17 Jul 2025 13:50:22 +0000
Message-ID: <425909.rc2213407959@nixpkgs.nixlore.dev>
In-Reply-To: <425909.rc2213355142@nixpkgs.nixlore.dev>
References: <425909@nixpkgs.nixlore.dev> <425909.rc2213355142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425909#discussion_r2213407959
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cargoHash = "sha256-INbXvNfn3vmXzZgaDUwl1wgbQ2wVQcCP0ZV2dpZedQY=";
> +
> +  checkFlags = [
> +    # This test requires external network access
> +    "--skip=resolve_domain"
> +  ];
> +

It gives the information needed to one of the bots (r-ryantm) so it sends updates to this package automatically as PRs, then you can basically test and merge them by yourself.
