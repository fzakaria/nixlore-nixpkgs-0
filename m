From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headplane: 0.6.3 -> 0.7.0, inherit headplane-agent from headplane, nixos/headplane: clean up deprecated options
Date: Thu, 16 Jul 2026 00:54:08 +0000
Message-ID: <538802.rc3591798518@nixpkgs.nixlore.dev>
In-Reply-To: <538802.patch.a75101a46ba4@nixpkgs.nixlore.dev>
References: <538802@nixpkgs.nixlore.dev> <538802.patch.a75101a46ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538802#discussion_r3591798518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
> @@ -3,32 +3,32 @@
> [...]
> +  nodejs_24,
>    pnpm_10,
>    pnpmConfigHook,
>    stdenv,
>  }:
>  let
>    pname = "headplane";
>    # Note, if you are upgrading this, you should upgrade headplane-agent at the same time

```suggestion
```
