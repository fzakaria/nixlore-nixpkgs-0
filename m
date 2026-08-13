From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: use configured nix package
Date: Thu, 13 Aug 2026 13:34:32 +0000
Message-ID: <552257.c5281134917@nixpkgs.nixlore.dev>
In-Reply-To: <552257@nixpkgs.nixlore.dev>
References: <552257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552257#issuecomment-5281134917
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One less nix to compile when you change nix.package. Randomly noticed that when compiling that I compiled 2 nix for no good reason.

Most users shouldn't recompile Nix for building the manual. If you are so eager to avoid using Nix entirely, maybe write an overlay? That should apply to `buildPackages` as well I think. Also, breaking cross compilation of images that include the documentation is out of the question if you ask me.
