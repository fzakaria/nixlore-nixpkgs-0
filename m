From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] libz: drop
Date: Thu, 03 Dec 2026 15:36:22 +0000
Message-ID: <597089.rc4787138600@nixpkgs.nixlore.dev>
In-Reply-To: <597089.patch.7529d716f876@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev> <597089.patch.7529d716f876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089#discussion_r4787138600
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1617,6 +1614,7 @@ mapAliases {
>    libXxf86dga = libxxf86dga; # Added 2026-02-06
>    libXxf86misc = libxxf86misc; # Added 2026-02-06
>    libXxf86vm = libxxf86vm; # Added 2026-02-06
> +  libz = throw "'libz' has been removed as it is an unmaintained fork of zlib, and has been confused for the true zlib."; # Added 2026-12-03

```suggestion
  libz = throw "'libz' has been removed as it is an unmaintained fork of zlib, and has been confused for the true zlib. You likely want 'zlib' instead."; # Added 2026-12-03
```
or something to that effect, just to be very explicit
