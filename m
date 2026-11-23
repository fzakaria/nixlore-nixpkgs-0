From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 23 Nov 2026 18:42:18 +0000
Message-ID: <552103.rc4670333093@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4670333093
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision.nix b/nixos/modules/services/mail/stalwart/provision.nix
> @@ -0,0 +1,219 @@
> [...]
> +
> +            scope = lib.mkOption {
> +              type = lib.types.nullOr lib.types.json;
> +              description = ''
> +                Optional scope to restrict which objects this operation can affect.
> +                Should be a partial value of the object type.
> +                This is especially useful when `reconcile` is `true`, only objects that match the scope will be considered for deletion.
> +                Read the [documentation](https://stalw.art/docs/management/cli/apply/#scoping-an-operation-with-scope) for more information.

```suggestion
                Read the [documentation](https://stalw.art/docs/management/cli/idempotent-plans/#scoping-an-operation-with-scope) for more information.
```
