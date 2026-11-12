From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Thu, 12 Nov 2026 14:27:56 +0000
Message-ID: <586824.rc4551734255@nixpkgs.nixlore.dev>
In-Reply-To: <586824.patch.f141184b597f@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.patch.f141184b597f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4551734255
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigimax/default.nix b/pkgs/development/python-modules/sigimax/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  optional-dependencies = {
> +    qt = [
> +      pyqt5
> +    ];
> +    test = [
> +      pytest
> +      pytest-xvfb
> +    ];

Here's it is simpler - just remove it.
