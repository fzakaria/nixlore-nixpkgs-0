From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine64: aarch64-darwin build?
Date: Sun, 14 Jun 2026 00:39:21 +0000
Message-ID: <524221.c4700242996@nixpkgs.nixlore.dev>
In-Reply-To: <524221@nixpkgs.nixlore.dev>
References: <524221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524221#issuecomment-4700242996
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things are changing! See https://discourse.nixos.org/t/x86-64-darwin-removal-and-wine/77532/6.

The short of it is CrossOver 27 will be ARM64 native and not use Rosetta 2 for Intel support. Once the source releases, I’ll look at extracting the patches (assuming support doesn’t land upstream sooner, or I can get it working earlier).
