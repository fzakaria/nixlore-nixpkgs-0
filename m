From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron{,-bin,-chromedriver}: 38 -> 41
Date: Fri, 20 Mar 2026 18:48:47 +0000
Message-ID: <501642.rc2967431503@nixpkgs.nixlore.dev>
In-Reply-To: <501642.patch.7992dd69bd99@nixpkgs.nixlore.dev>
References: <501642@nixpkgs.nixlore.dev> <501642.patch.7992dd69bd99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501642#discussion_r2967431503
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splayer/package.nix b/pkgs/by-name/sp/splayer/package.nix
> @@ -19,6 +19,9 @@
>    nix-update-script,
>    removeReferencesTo,
>  }:
> +let
> +  electron = electron_40;
> +in

For splayer, the upstream project uses electron 39.
Could you also add pnpm to the let expression for me?
```suggestion
let
  pnpm = pnpm_10_29_2;
  electron = electron_39;
in
```
