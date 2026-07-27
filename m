From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nominatim-api: fix pname to match python metadata
Date: Mon, 27 Jul 2026 13:41:52 +0000
Message-ID: <546265.rc3657725165@nixpkgs.nixlore.dev>
In-Reply-To: <546265.patch.6a2061189846@nixpkgs.nixlore.dev>
References: <546265@nixpkgs.nixlore.dev> <546265.patch.6a2061189846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546265#discussion_r3657725165
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -410,6 +410,7 @@ mapAliases {
>    ninja-python = throw "'ninja-python' has been renamed to/replaced by 'ninja'"; # Converted to throw 2025-10-29
>    nitpick = throw "'nitpick' has been removed because it was unmaintained upstream since 2017 and using python2"; # added 2025-08-25
>    nixpkgs = throw "nixpkgs has been removed as its dependency pythonix was removed"; # added 2025-07-24
> +  nominatim = warnAlias "'nominatim' has been renamed to by 'nominatim-api'" nominatim-api; # Added 2026-07-27

```suggestion
  nominatim = warnAlias "'nominatim' has been renamed to 'nominatim-api'" nominatim-api; # Added 2026-07-27
```
