From: "seikeundso" <seikeundso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rpki-client: init at 9.6
Date: Mon, 06 Oct 2025 18:02:37 +0000
Message-ID: <446920.rc2407745992@nixpkgs.nixlore.dev>
In-Reply-To: <446920.rc2386325267@nixpkgs.nixlore.dev>
References: <446920@nixpkgs.nixlore.dev> <446920.rc2386325267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446920#discussion_r2407745992
X-GitHub-Login: seikeundso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +}:
> +
> +let
> +  openbsd = fetchFromGitHub {
> +    name = "portable";
> +    owner = "rpki-client";
> +    repo = "rpki-client-openbsd";
> +    rev = "master";

Perfect :) Then this should work
