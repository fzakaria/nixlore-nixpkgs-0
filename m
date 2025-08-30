From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 17:08:55 +0000
Message-ID: <426687.rc2312026467@nixpkgs.nixlore.dev>
In-Reply-To: <426687.rc2311873699@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.rc2311873699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312026467
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,192 @@
> [...]
> +
> +    mode = lib.mkOption {
> +      default = "prod";
> +      type = lib.types.enum [
> +        "prod"
> +        "dev"
> +        "demo"
> +      ];

You're totally right. I moved to a more generic way of specifying env variables instead !
