From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mstpd: 0.0.8 -> 0.1.0 (fixes nixosTests.containers-restart_networking)
Date: Mon, 19 Jan 2026 11:23:34 +0000
Message-ID: <476636.c3767833621@nixpkgs.nixlore.dev>
In-Reply-To: <476636@nixpkgs.nixlore.dev>
References: <476636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476636#issuecomment-3767833621
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work and it's been commented since forever:

https://github.com/NixOS/nixpkgs/blob/68729958e889b7db114fcb3f5ca297d28ae59165/nixos/tests/containers-restart_networking.nix#L90

I'm not a hardcore networking guy, so I can't really tell if the test makes sense or not - that's why eventually I've decided to opt into a simpler approach, one that just makes sure that mstpd sees the bridge and can configure it.

I assume that if the functionality really was broken the entire time, we would've heard about it by now - that's why I'm leaning towards "probably the test is funny".
