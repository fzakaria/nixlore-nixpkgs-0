From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/jitterentropy-rngd: crashes on startup due to seccomp blocking mlock
Date: Wed, 03 Jun 2026 16:20:40 +0000
Message-ID: <519723.c4614506847@nixpkgs.nixlore.dev>
In-Reply-To: <519723@nixpkgs.nixlore.dev>
References: <519723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519723#issuecomment-4614506847
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a regression - jitterentropy-rngd worked fine for me on 25.11 but hit this error when I upgraded to 26.05
