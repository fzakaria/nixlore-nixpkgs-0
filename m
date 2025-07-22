From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: add package option
Date: Tue, 22 Jul 2025 17:09:39 +0000
Message-ID: <427455.rc2223268757@nixpkgs.nixlore.dev>
In-Reply-To: <427455.patch.608df331d8fc@nixpkgs.nixlore.dev>
References: <427455@nixpkgs.nixlore.dev> <427455.patch.608df331d8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427455#discussion_r2223268757
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -117,6 +114,10 @@ in
>          description = "Enable Mailman on this host. Requires an active MTA on the host (e.g. Postfix).";
>        };
>  
> +      packageSet = lib.mkPackageOption pkgs "mailmanPackages" { } // {
> +        type = lib.types.raw;

```suggestion
        type = lib.types.attrs;
```

?
