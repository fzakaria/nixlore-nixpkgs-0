From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyzls: init
Date: Sun, 01 Nov 2026 18:00:56 +0000
Message-ID: <578341.rc4436746511@nixpkgs.nixlore.dev>
In-Reply-To: <578341.patch.45361ae81ae3@nixpkgs.nixlore.dev>
References: <578341@nixpkgs.nixlore.dev> <578341.patch.45361ae81ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578341#discussion_r4436746511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
> @@ -24,25 +26,43 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-aB3XGcyCQStxY2KDFxhcfmG5EzaBCBQ1AzkMPmRQ39s=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # add install-zls step
    (fetchpatch {
```
