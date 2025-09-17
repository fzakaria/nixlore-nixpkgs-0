From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify/darwin: add warning to check timestamp
Date: Wed, 17 Sep 2025 19:49:15 +0000
Message-ID: <442057.rc2356615795@nixpkgs.nixlore.dev>
In-Reply-To: <442057.patch.e8f40168fbd0@nixpkgs.nixlore.dev>
References: <442057@nixpkgs.nixlore.dev> <442057.patch.e8f40168fbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442057#discussion_r2356615795
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
> @@ -14,10 +14,12 @@ stdenv.mkDerivation {
>    version = "1.2.70.409";
>  
>    src =
> +    # WARNING: This Wayback Machine URL redirects to the closest timestamp.
> +    # Future maintainers must manually check the timestamp exists.

```suggestion
    # WARNING: This Wayback Machine URL redirects to the closest timestamp.
    # Future maintainers must manually check the timestamp exists and exactly matches at:
    # https://web.archive.org/web/*/https://download.scdn.co/SpotifyARM64.dmg
```
