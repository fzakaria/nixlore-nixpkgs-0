From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: umockdev when building in QEMU
Date: Sun, 08 Nov 2026 23:37:10 +0000
Message-ID: <570197.c6728761434@nixpkgs.nixlore.dev>
In-Reply-To: <570197@nixpkgs.nixlore.dev>
References: <570197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570197#issuecomment-6728761434
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinpitt ok, thanks! 

@raboof I suggest you try to reproduce with qemu on a non-NixOS distribution, and maybe open an issue upstream, ideally with the test suite / qemu wrapper changed to emit more logs. 

But I'm afraid there's not much else we can do here in downstream nixpkgs either, so closing this issue.
