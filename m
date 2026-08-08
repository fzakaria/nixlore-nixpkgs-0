From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zbar: fix and rename from python3Packages.python-zbar
Date: Sat, 08 Aug 2026 18:03:50 +0000
Message-ID: <550350.rc3741266809@nixpkgs.nixlore.dev>
In-Reply-To: <550350.patch.0c2518e5116b@nixpkgs.nixlore.dev>
References: <550350@nixpkgs.nixlore.dev> <550350.patch.0c2518e5116b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550350#discussion_r3741266809
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -578,6 +572,7 @@ mapAliases {
>    python-subunit = throw "'python-subunit' has been renamed to/replaced by 'subunit'"; # Converted to throw 2025-10-29
>    python-u2flib-server = throw "'python-u2flib-server' has been removed, since it was broken and archived upstream"; # added 2025-11-08
>    python-unshare = throw "python-unshare was removed as unmaintained since 2016"; # added 2025-05-25
> +  python-zbar = throw "'python-zbar' has been renamed to/replaced by 'zbar'"; # Converted to throw 2026-07-22

Use an implicit alias please!
```suggestion
  python-zbar = zbar; # Added 2026-08-08
```
