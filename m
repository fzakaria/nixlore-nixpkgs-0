From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agave: 37 -> 39
Date: Fri, 06 Nov 2026 00:24:37 +0000
Message-ID: <582308.rc4487663292@nixpkgs.nixlore.dev>
In-Reply-To: <582308.patch.75f69961cf32@nixpkgs.nixlore.dev>
References: <582308@nixpkgs.nixlore.dev> <582308.patch.75f69961cf32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582308#discussion_r4487663292
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agave/package.nix b/pkgs/by-name/ag/agave/package.nix
> @@ -36,7 +43,8 @@ stdenv.mkDerivation {
>    meta = {
>      description = "TrueType monospaced typeface designed for X environments";
>      homepage = "https://b.agaric.net/page/agave";
> -    license = lib.licenses.mit;
> +    license = lib.licenses.ofl;

```suggestion
    license = with lib.licenses; [
      mit
      ofl
    ];
```
