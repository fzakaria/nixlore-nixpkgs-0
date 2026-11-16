From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Mon, 16 Nov 2026 11:56:08 +0000
Message-ID: <586824.rc4585399209@nixpkgs.nixlore.dev>
In-Reply-To: <586824.patch.4843976adf07@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.patch.4843976adf07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4585399209
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -40,65 +44,78 @@
> [...]
>    sphinxcontrib-svg2pdfconverter,
> +  sphinxext-opengraph,
>    opencv-python-headless,
>    pyinstaller,
> -  pyqt5,
> -  httpx,
> -  pytest,
> -  pytest-xvfb,

Don't forget to move these attributes downwards to the `# tests` category when you remove the `optional-dependencies.tests` attribute.
