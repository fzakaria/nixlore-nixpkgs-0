From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocp: init at 3.5.0, ancient: init at 2.3.0
Date: Mon, 20 Jul 2026 12:20:23 +0000
Message-ID: <539709.rc3614209326@nixpkgs.nixlore.dev>
In-Reply-To: <539709.patch.43dc04bfad5e@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev> <539709.patch.43dc04bfad5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709#discussion_r3614209326
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ancient/package.nix b/pkgs/by-name/an/ancient/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pkg-config
> +    autoconf-archive
> +  ];
> +
> +  meta = {
> +    description = "Modern decompressor for old data compression formats";
> +    longDescription = ''
> +      This is a collection of decompression routines for old formats popular in the Amiga, Atari computers and some other systems from 80's and 90's as well as some that are currently used which were used in a some specific way in these old systems.

```
Collection of decompression routines for old formats 
popular in the Amiga, Atari, and some other systems from
the 80's and 90's, as well as some that are currently
used which were used in some specific way in these old systems.
```
Newlines and some grammar things
