From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/documenso: init module
Date: Sun, 23 Nov 2025 04:23:35 +0000
Message-ID: <458221.rc2553764918@nixpkgs.nixlore.dev>
In-Reply-To: <458221.patch.7ce2f05b5072@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev> <458221.patch.7ce2f05b5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221#discussion_r2553764918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/documenso.nix b/nixos/modules/services/web-apps/documenso.nix
> @@ -0,0 +1,204 @@
> [...]
> +          NEXT_PRIVATE_DATABASE_URL = cfg.database.url;
> +          NEXT_PRIVATE_DIRECT_DATABASE_URL = cfg.database.url;
> +          NEXT_PRIVATE_ENCRYPTION_KEY = cfg.privateEncryptionKey;
> +          NEXT_PRIVATE_ENCRYPTION_SECONDARY_KEY = cfg.privateEncryptionSecondairyKey;
> +          NEXT_PUBLIC_WEBAPP_URL = "http://localhost:${builtins.toString cfg.serverPort}";
> +          NEXT_PRIVATE_INTERNAL_WEBAPP_URL = "http://localhost:${builtins.toString cfg.serverPort}";
> +          PORT = builtins.toString cfg.serverPort;
> +          #NEXT_PRIVATE_JOBS_PROVIDER="local";

```suggestion
```
