From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot-resolver: skip config validation when cross-compiling
Date: Sat, 27 Dec 2025 08:32:05 +0000
Message-ID: <474509.c3693832324@nixpkgs.nixlore.dev>
In-Reply-To: <474509@nixpkgs.nixlore.dev>
References: <474509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474509#issuecomment-3693832324
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> config validation of a service like this is a valuable thing to have (may lose connectivity if config is malformed). is it possible to validate using the configured package, by means of `stdenv.hostPlatform.emulator buildPackages`?

oh sweet, I literally just made this change, then came here to see you had the same idea :) totally agree, much nicer to not skip
