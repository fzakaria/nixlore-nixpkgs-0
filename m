From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia: withPackages causes type comparison to fail
Date: Sat, 11 Apr 2026 01:49:30 +0000
Message-ID: <508649.c4227703356@nixpkgs.nixlore.dev>
In-Reply-To: <508649@nixpkgs.nixlore.dev>
References: <508649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508649#issuecomment-4227703356
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, my first guess is it's precompiling in that this isn't a display? What happens if you do `precompile = false`? See https://nixos.org/manual/nixpkgs/stable/#julia-withpackage
