From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linear: no bin/ launcher, `nix run nixpkgs#linear` fails on darwin
Date: Wed, 05 Aug 2026 17:04:15 +0000
Message-ID: <549164.c5194838023@nixpkgs.nixlore.dev>
In-Reply-To: <549164@nixpkgs.nixlore.dev>
References: <549164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549164#issuecomment-5194838023
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this an intended design choice of nixpkgs. No other darwin binary package has support for this AFAIK, which makes sense considering that app bundles aren't normal binaries.

If https://github.com/NixOS/nixpkgs/pull/539500 gets merged it'll be trivial to write a personal shell alias/function that uses it alongside `open -na` to achieve what you want. I doubt upstream support for this in nixpkgs will be accepted though.
