From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Tue, 23 Jun 2026 01:30:38 +0000
Message-ID: <523484.rc3456438734@nixpkgs.nixlore.dev>
In-Reply-To: <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3456438734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -220,6 +200,7 @@ let
>      ];
>  
>      buildPhase = ''
> +      chmod -R +w ..

```suggestion
```
