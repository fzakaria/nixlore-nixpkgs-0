From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 19:50:14 +0000
Message-ID: <573013.rc4318148208@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4318148208
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +        "d ${cfg.dataDir}/.affine/config 0750 ${cfg.user} ${cfg.group} - -"
> +        "d ${cfg.dataDir}/storage 0750 ${cfg.user} ${cfg.group} - -"
> +      ]
> +      ++ lib.optional (
> +        cfg.settings.storages.blob.storage.provider == "fs"
> +        || cfg.settings.storages.avatar.storage.provider == "fs"
> +      ) "d ${cfg.dataDir}/storage 0750 ${cfg.user} ${cfg.group} - -";
> +

```suggestion
```
