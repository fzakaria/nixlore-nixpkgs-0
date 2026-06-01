From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: add `enable` option
Date: Mon, 01 Jun 2026 15:22:37 +0000
Message-ID: <526690.c4594004553@nixpkgs.nixlore.dev>
In-Reply-To: <526690@nixpkgs.nixlore.dev>
References: <526690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526690#issuecomment-4594004553
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure `console` refers to getty because that's what we use.

When you enable `kmscon` service you're running getty **under** kmscon. If it instead ran `${pkgs.shadow}/bin/login`, then sure, I guess.

And what happens when you enable `console` without getty? I'm pretty sure that getty is also run over serial.
