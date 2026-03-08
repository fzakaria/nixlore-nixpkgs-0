From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nextcloud-notify=5Fpush:_assert_that_not_?= =?utf-8?q?the_sqlite_db_backend_is=E2=80=A6?=
Date: Sun, 08 Mar 2026 02:09:55 +0000
Message-ID: <478869.rc2901127169@nixpkgs.nixlore.dev>
In-Reply-To: <478869.rc2679295276@nixpkgs.nixlore.dev>
References: <478869@nixpkgs.nixlore.dev> <478869.rc2679295276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478869#discussion_r2901127169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -72,6 +72,13 @@ in
>    );
>  
>    config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = config.services.nextcloud.config.dbtype != "sqlite";

I cannot find sqlite specific code.
