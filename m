From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests/cosmic: test more GUI packages
Date: Sun, 07 Dec 2025 18:17:59 +0000
Message-ID: <468715.rc2596497455@nixpkgs.nixlore.dev>
In-Reply-To: <468715.patch.98a473bf3b64@nixpkgs.nixlore.dev>
References: <468715@nixpkgs.nixlore.dev> <468715.patch.98a473bf3b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468715#discussion_r2596497455
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cosmic.nix b/nixos/tests/cosmic.nix
> @@ -42,6 +42,9 @@
>        # infrastructure.
>        jq
>        lswt
> +
> +      firefox

I am not convinced that we should test firefox and mpv here?
Especially since that might mean we need to build firefox on unstable potentially regularly.
