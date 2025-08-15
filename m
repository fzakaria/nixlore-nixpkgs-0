From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify/darwin: 1.2.64.408 -> 1.2.69.449
Date: Fri, 15 Aug 2025 18:39:20 +0000
Message-ID: <433211.rc2279658041@nixpkgs.nixlore.dev>
In-Reply-To: <433211.patch.6b1a0791424c@nixpkgs.nixlore.dev>
References: <433211@nixpkgs.nixlore.dev> <433211.patch.6b1a0791424c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433211#discussion_r2279658041
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
> @@ -11,18 +11,18 @@
> [...]
> +        hash = "sha256-x9lpcQI1kZc4OIvQBhKXmI7t/2DIDbzufZhpNCKTxPA=";
>        })
>      else
>        (fetchurl {
> -        url = "https://web.archive.org/web/20250522130546/https://download.scdn.co/Spotify.dmg";
> -        hash = "sha256-P8itkT2w7xQl0WfMLcNHgi1zcoYMqOdGmNDXdwhZBUs=";
> +        url = "https://web.archive.org/web/20250811170211/https://download.scdn.co/Spotify.dmg";
> +        hash = "sha256-ZdA+d0bFykDIv1w8zl2k7MWvWGpJhXBLyTno8miUuLw=";

I'm getting a hash mismatch for x86_64-darwin:

```
         specified: sha256-ZdA+d0bFykDIv1w8zl2k7MWvWGpJhXBLyTno8miUuLw=
            got:    sha256-z6pmQ3Wmwnd3YQNf1WPdPNCRxHX1PjqAEt50trGe0Bk=
```
