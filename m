From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgm2x: Pin to old C standard
Date: Wed, 15 Apr 2026 14:20:06 +0000
Message-ID: <510311.c4252848541@nixpkgs.nixlore.dev>
In-Reply-To: <510311@nixpkgs.nixlore.dev>
References: <510311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510311#issuecomment-4252848541
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's abunch of Darwin failures in stuff that I maintain, because I neither can nor *want* to touch a macOS that's modern enough to have Nixpkgs support. Will prolly add `broken = stdenv.hostPlatform.isDarwin` to the failing stuff that I maintain during ZHF…
