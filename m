From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Wed, 14 Jan 2026 07:18:35 +0000
Message-ID: <471712.rc2689251996@nixpkgs.nixlore.dev>
In-Reply-To: <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2689251996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    owner = "librelane";
> +    repo = "librelane";
> +    rev = finalAttrs.rev;
> +    hash = "sha256-//gG1W6JWRJoZl1tPQmq3BwEGepXY0m4gWa/JmAvYDs=";
> +  };
> +
> +  patches = [
> +    ./fix_click_api.patch

Can we try to upstream that?
