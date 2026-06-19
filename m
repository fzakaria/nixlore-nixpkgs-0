From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] datalab: init at 1.2.1
Date: Fri, 19 Jun 2026 09:12:19 +0000
Message-ID: <532949.rc3441453577@nixpkgs.nixlore.dev>
In-Reply-To: <532949.patch.c9bb7dd511cb@nixpkgs.nixlore.dev>
References: <532949@nixpkgs.nixlore.dev> <532949.patch.c9bb7dd511cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532949#discussion_r3441453577
X-GitHub-Login: imincik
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

qt6 and pyqt6 [should be supported](https://github.com/DataLab-Platform/DataLab/blob/main/doc/release_notes/release_1.01.md#datalab-version-110-2026-02-02)
