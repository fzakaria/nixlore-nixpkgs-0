From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pymupdf: 1.27.2.2 -> 1.27.2.3
Date: Fri, 08 May 2026 20:05:25 +0000
Message-ID: <514261.rc3211047204@nixpkgs.nixlore.dev>
In-Reply-To: <514261.patch.6db41eb77fdf@nixpkgs.nixlore.dev>
References: <514261@nixpkgs.nixlore.dev> <514261.patch.6db41eb77fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514261#discussion_r3211047204
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix

I see that you edited pymupdf/PyMuPDF#4988 to say this:

> P.S. Also fails on Linux in the same way.

Given that, should we be disabling SWIG tests for all platforms, not just Darwin?
