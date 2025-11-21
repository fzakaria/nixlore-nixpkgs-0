From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.wasi32.buildPackages.rustc
Date: Fri, 21 Nov 2025 11:17:11 +0000
Message-ID: <463589.c3562571675@nixpkgs.nixlore.dev>
In-Reply-To: <463589@nixpkgs.nixlore.dev>
References: <463589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463589#issuecomment-3562571675
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get this to build over at https://github.com/NixOS/nixpkgs/pull/463720

We should find a proper solution for `wasi-sysroot` tho, I don't think it should stay like that, but we can discuss that in the PR.

I tried to use it to build js-pdk (by cloning the repo manually), but it failed, perhaps it needs some additional flags. I'll play around with your derivation to see if I can get it to work.
