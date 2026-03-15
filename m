From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Sun, 15 Mar 2026 14:59:58 +0000
Message-ID: <494568.rc2936859409@nixpkgs.nixlore.dev>
In-Reply-To: <494568.patch.04c03c79edbb@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.patch.04c03c79edbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2936859409
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,154 @@
> [...]
> +      enable = lib.mkEnableOption "Kvrocks server";
> +
> +      package = lib.mkPackageOption pkgs "kvrocks" { };
> +
> +      user = lib.mkOption {
> +        type = lib.types.str;
> +        default = "kvrocks";
> +        description = "User account under which kvrocks runs";

```suggestion
        description = "User account under which kvrocks runs.";
```
