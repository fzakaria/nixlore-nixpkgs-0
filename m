From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-notifier: rename from pynotifier
Date: Wed, 29 Jul 2026 19:11:11 +0000
Message-ID: <546311.rc3677342347@nixpkgs.nixlore.dev>
In-Reply-To: <546311.rc3676974062@nixpkgs.nixlore.dev>
References: <546311@nixpkgs.nixlore.dev> <546311.rc3676974062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546311#discussion_r3677342347
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -498,6 +498,7 @@ mapAliases {
>    PyMVGLive = throw "'PyMVGLive' has been renamed to/replaced by 'pymvglive'"; # Converted to throw 2025-10-29
>    pymyq = throw "'pymyq' has been renamed to/replaced by 'python-myq'"; # Converted to throw 2025-10-29
>    pymystem3 = throw "'pymystem3' has been removed because it is broken and unmaintained"; # Added 2026-04-19
> +  pynotifier = py-notifier; # Added 2026-07-27

That was my previous go-to, but apparently aliases in this are converted on a schedule 
 
* https://github.com/NixOS/nixpkgs/issues/493853
