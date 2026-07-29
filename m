From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-notifier: rename from pynotifier
Date: Wed, 29 Jul 2026 18:16:40 +0000
Message-ID: <546311.rc3676974062@nixpkgs.nixlore.dev>
In-Reply-To: <546311.patch.f6ce7a4d4e33@nixpkgs.nixlore.dev>
References: <546311@nixpkgs.nixlore.dev> <546311.patch.f6ce7a4d4e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546311#discussion_r3676974062
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -498,6 +498,7 @@ mapAliases {
>    PyMVGLive = throw "'PyMVGLive' has been renamed to/replaced by 'pymvglive'"; # Converted to throw 2025-10-29
>    pymyq = throw "'pymyq' has been renamed to/replaced by 'python-myq'"; # Converted to throw 2025-10-29
>    pymystem3 = throw "'pymystem3' has been removed because it is broken and unmaintained"; # Added 2026-04-19
> +  pynotifier = py-notifier; # Added 2026-07-27

shouldn't we `warnAlias`, because it is bound to be removed!
