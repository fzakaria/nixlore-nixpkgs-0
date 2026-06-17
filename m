From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Wed, 17 Jun 2026 23:45:40 +0000
Message-ID: <532586.rc3432106027@nixpkgs.nixlore.dev>
In-Reply-To: <532586.patch.ab07fe7308c0@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev> <532586.patch.ab07fe7308c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#discussion_r3432106027
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sure.nix b/nixos/modules/services/web-apps/sure.nix
> @@ -0,0 +1,580 @@
> [...]
> +        users.groups = lib.mkIf (cfg.group == "sure") { ${cfg.group} = { }; };
> +      }
> +    ]
> +  );
> +
> +  meta.maintainers = with lib.maintainers; [
> +    pjrm
> +  ];

Since my maintainers PR got merged, a rebase would now be needed and:

```suggestion
  meta.maintainers = with lib.maintainers; [
    _74k1
    pjrm
  ];
```
