From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tuwunel: added environmentFile option
Date: Mon, 25 May 2026 21:34:07 +0000
Message-ID: <521402.rc3300035141@nixpkgs.nixlore.dev>
In-Reply-To: <521402.patch.e21e664067a8@nixpkgs.nixlore.dev>
References: <521402@nixpkgs.nixlore.dev> <521402.patch.e21e664067a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521402#discussion_r3300035141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -62,6 +62,19 @@ in
>        };
>      };
>  
> +    secretFile = lib.mkOption {

```suggestion
    environmentFile = lib.mkOption {
```
