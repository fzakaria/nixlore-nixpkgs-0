From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Tue, 06 Oct 2026 05:59:23 +0000
Message-ID: <540720.c6010341409@nixpkgs.nixlore.dev>
In-Reply-To: <540720@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#issuecomment-6010341409
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this somehow changed eval, starting to trigger an older bug
https://hydra.nixos.org/build/348098492/step/1/log/tail
blocking the nixpkgs-unstable channel and your subsequent PR does not fix that.

We should fix that old bug of course, but I wanted to ping to ensure that the evaluation changes were expected/intentional.
