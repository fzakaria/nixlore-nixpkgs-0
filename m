From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel: fix clang builds
Date: Tue, 07 Oct 2025 14:29:04 +0000
Message-ID: <449516.c3377170647@nixpkgs.nixlore.dev>
In-Reply-To: <449516@nixpkgs.nixlore.dev>
References: <449516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449516#issuecomment-3377170647
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about this. `buildPackages.stdenv` is commonly used throughout Nixpkgs, so I'm not sure it makes sense to do something different in just one place.  Is the issue that Linux is conflating CC and HOSTCC somewhere?  It should be fine to have GCC HOSTCC and Clang CC.
