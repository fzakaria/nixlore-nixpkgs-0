From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Fri, 13 Feb 2026 12:25:57 +0000
Message-ID: <490062.rc2803958495@nixpkgs.nixlore.dev>
In-Reply-To: <490062.rc2803463730@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.rc2803463730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2803958495
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/plugins/default.nix b/pkgs/by-name/re/reaction/plugins/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  callPackage,
> +  rustPlatform,
> +  reaction,
> +}:
> +let
> +  # NOTE: plugins are binaries, so no special integration with the derivation is required
> +  # mkReactionPlugin is meant for only official plugins living in the reaction source tree
> +  mkReactionPlugin =

LGTM!
