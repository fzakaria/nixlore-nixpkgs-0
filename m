From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: gcc
Date: Wed, 20 Aug 2025 06:37:41 +0000
Message-ID: <435070.c3204393817@nixpkgs.nixlore.dev>
In-Reply-To: <435070@nixpkgs.nixlore.dev>
References: <435070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435070#issuecomment-3204393817
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll have discrepancies anyway.  On darwin the default stdenv is based on clang.  On linux it's this gcc.  So every stdenv on linux would now contain objc (including the complex bootstrapping process, etc.)?  Intuitively I'd be careful about that.
