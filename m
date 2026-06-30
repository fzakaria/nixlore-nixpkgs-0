From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sayonara: migrate to pcre2
Date: Tue, 30 Jun 2026 16:10:05 +0000
Message-ID: <532653.rc3500202756@nixpkgs.nixlore.dev>
In-Reply-To: <532653.patch.6279c9ac09ab@nixpkgs.nixlore.dev>
References: <532653@nixpkgs.nixlore.dev> <532653.patch.6279c9ac09ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532653#discussion_r3500202756
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sayonara/package.nix b/pkgs/by-name/sa/sayonara/package.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      libpulseaudio
> -    pcre
> +    pcre2

```suggestion
```
