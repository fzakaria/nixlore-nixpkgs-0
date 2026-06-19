From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] datalab: init at 1.2.1
Date: Fri, 19 Jun 2026 09:14:14 +0000
Message-ID: <532949.rc3441463447@nixpkgs.nixlore.dev>
In-Reply-To: <532949.rc3441453577@nixpkgs.nixlore.dev>
References: <532949@nixpkgs.nixlore.dev> <532949.rc3441453577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532949#discussion_r3441463447
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -0,0 +1,171 @@
> [...]
> +  sphinx-copybutton,
> +  sphinx-design,
> +  sphinx-intl,
> +  sphinx-sitemap,
> +  sphinxcontrib-svg2pdfconverter,
> +  opencv-python-headless,
> +  pyinstaller,
> +  pyqt5,

Yes, and I actually started with qt6, but I had issues running it as the program kept segfaulting on start. Perhaps I should have noted this.
