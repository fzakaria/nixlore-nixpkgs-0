From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.build.images: warn if system.build.image is defined...
Date: Tue, 02 Dec 2025 15:00:12 +0000
Message-ID: <465102.c3602487297@nixpkgs.nixlore.dev>
In-Reply-To: <465102@nixpkgs.nixlore.dev>
References: <465102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465102#issuecomment-3602487297
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa I target `staging-nixos` now, ran tests for `tests.nixos-functions.nixos-test` & `nixos-install-tools` as well as checked basic functionality of building the closure itself and images thereof with, and without another image in the toplevel.

The only annoyance is that `nixos-rebuild build-image` shows the eval warning twice, but thats a) better than no warning and b) should be fixed in a follow-up over there imo.
