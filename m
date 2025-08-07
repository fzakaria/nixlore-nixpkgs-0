From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Thu, 07 Aug 2025 08:01:25 +0000
Message-ID: <430835.rc2259472104@nixpkgs.nixlore.dev>
In-Reply-To: <430835.rc2259449177@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev> <430835.rc2259449177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#discussion_r2259472104
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
> @@ -75,6 +83,13 @@ in
> [...]
> +    users = {
> +      users.sing-box = {
> +        isSystemUser = true;
> +        group = "sing-box";
> +      };
> +      groups.sing-box = { };
> +    };
> +  };

Ref https://github.com/NixOS/nixpkgs/pull/430835#discussion_r2252778316
