From: "alibabashack" <alibabashack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfium: provide CMake package configuration
Date: Mon, 12 Oct 2026 12:16:37 +0000
Message-ID: <572969.c6124088977@nixpkgs.nixlore.dev>
In-Reply-To: <572969@nixpkgs.nixlore.dev>
References: <572969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572969#issuecomment-6124088977
X-GitHub-Login: alibabashack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter Thanks a lot! This works for me on x86_64.

Since I have never checked a nixpkgs PR before, here is what I did. Please let me know if there is something else to do.

* In my project's flake.nix: nixpkgs.url = "github:NixOS/nixpkgs/pull/572969/head";
* Re-evaluated the dev shell based on new flake.nix
* Configured my CMake based project: `find_package(PDFium REQUIRED)` finds the lib, now.
* Built and ran my project: Links and runs fine, making use of pdfium.
