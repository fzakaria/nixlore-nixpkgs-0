From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaharbor: init at 2.1.0
Date: Fri, 07 Aug 2026 04:01:30 +0000
Message-ID: <550041.rc3733343737@nixpkgs.nixlore.dev>
In-Reply-To: <550041.patch.332fb9faf98e@nixpkgs.nixlore.dev>
References: <550041@nixpkgs.nixlore.dev> <550041.patch.332fb9faf98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550041#discussion_r3733343737
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediaharbor/package.nix b/pkgs/by-name/me/mediaharbor/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  rustPlatform,
> +  typescript,
> +  webkitgtk_4_1,
> +  wrapGAppsHook3,
> +  zlib,
> +  ...
> +}:
> +

Don't need a wildcard, the exact requested packages will always be supplied. 
```suggestion
  zlib,
}:

```
