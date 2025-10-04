From: "xNefas" <xNefas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantframe: 1.5.3 -> 1.5.4
Date: Sat, 04 Oct 2025 21:43:59 +0000
Message-ID: <448464.rc2404179231@nixpkgs.nixlore.dev>
In-Reply-To: <448464.patch.5d673c219bd6@nixpkgs.nixlore.dev>
References: <448464@nixpkgs.nixlore.dev> <448464.patch.5d673c219bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448464#discussion_r2404179231
X-GitHub-Login: xNefas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quantframe/package.nix b/pkgs/by-name/qu/quantframe/package.nix
> @@ -17,13 +17,13 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "quantframe";
> -  version = "1.5.3";
> +  version = "1.54";

```suggestion
  version = "1.5.4";
```
