From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Tue, 01 Sep 2026 00:10:42 +0000
Message-ID: <556079.rc3899583504@nixpkgs.nixlore.dev>
In-Reply-To: <556079.rc3899014503@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev> <556079.rc3899014503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#discussion_r3899583504
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nodebb.nix b/nixos/modules/services/web-apps/nodebb.nix
> @@ -0,0 +1,392 @@
> [...]
> +      email = lib.mkOption {
> +        type = lib.types.str;
> +        example = "admin@example.com";
> +        description = "Admin email created on first setup.";
> +      };
> +
> +      passwordFile = lib.mkOption {
> +        type = lib.types.path;

afaik no, we add the option to pass a file then sops people figure that out
