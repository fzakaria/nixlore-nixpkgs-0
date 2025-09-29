From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Mon, 29 Sep 2025 05:03:34 +0000
Message-ID: <433247.c3344912524@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-3344912524
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact, since cadquery-ocp vendors the headers of the OCCT version it's designed to build against, it's using the 7.9 interface with the 7.8 library.

Can we replace the cadquery vendered occt's headers with the nixpkgs's one c.f. https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python-ocp#n107

So we can use the cadquery-ocp 7.9 branch with fetching submodule pywrap, no more splited source.
