From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo{,0}: fix darwin build with std::from_chars polyform
Date: Mon, 09 Nov 2026 20:05:36 +0000
Message-ID: <583607.rc4517384858@nixpkgs.nixlore.dev>
In-Reply-To: <583607.patch.d3058d942bda@nixpkgs.nixlore.dev>
References: <583607@nixpkgs.nixlore.dev> <583607.patch.d3058d942bda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583607#discussion_r4517384858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podofo/package.nix b/pkgs/by-name/po/podofo/package.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-DnFmqbGpeACwpib+my1Np4USBA6SBmG6QWmscOSqN5k=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  patches = [
```
