From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add XWiki web app
Date: Sat, 21 Mar 2026 18:33:59 +0000
Message-ID: <491912.rc2969948157@nixpkgs.nixlore.dev>
In-Reply-To: <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
References: <491912@nixpkgs.nixlore.dev> <491912.patch.3d9fc9ab0f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491912#discussion_r2969948157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/xwiki.nix b/nixos/modules/services/web-apps/xwiki.nix
> @@ -0,0 +1,532 @@
> [...]
> +        after = [ "xwiki-install-bootstrap-xip.service" ];
> +        requires = [ "xwiki-install-bootstrap-xip.service" ];
> +      })
> +    ];
> +
> +    warnings =
> +      lib.optional (db.password != "")
> +        "services.xwiki.database.password will be stored as plaintext in the Nix store. Use database.passwordFile instead.";

```suggestion
```
not needed if we do not offer such an option in the first place.
