From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clickhouse: allow configuring with Nix attribute set
Date: Tue, 04 Nov 2025 19:44:37 +0000
Message-ID: <458319.rc2491854609@nixpkgs.nixlore.dev>
In-Reply-To: <458319.patch.ddac798a5a8c@nixpkgs.nixlore.dev>
References: <458319@nixpkgs.nixlore.dev> <458319.patch.ddac798a5a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458319#discussion_r2491854609
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -17,7 +23,86 @@ in
>  
>        enable = lib.mkEnableOption "ClickHouse database server";
>  
> -      package = lib.mkPackageOption pkgs "clickhouse" { };
> +      package = lib.mkPackageOption pkgs "clickhouse" {
> +        example = "clickhouse-lts";

```suggestion
        example = "pkgs.clickhouse-lts";
```
