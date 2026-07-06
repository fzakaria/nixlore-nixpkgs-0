From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: thunderbird-unwrapped (aarch64-linux)
Date: Mon, 06 Jul 2026 12:41:35 +0000
Message-ID: <538938.c4892902911@nixpkgs.nixlore.dev>
In-Reply-To: <538938@nixpkgs.nixlore.dev>
References: <538938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538938#issuecomment-4892902911
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: linker command failed with exit code 137

OOM killer.  You need really lots of RAM to perform the build.  (and lots of time, too.)
