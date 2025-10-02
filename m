From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Thu, 02 Oct 2025 05:09:55 +0000
Message-ID: <437667.c3359118615@nixpkgs.nixlore.dev>
In-Reply-To: <437667@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#issuecomment-3359118615
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failed with the following log, while `nix-build -A nixosTests.anubis` succeeds locally. Not sure why, any idea?

interestingly for me building locally it will sometimes work and then sometimes not work, and I keep getting different errors, either it can't find `/run/anubis/anubis.sock` or it fails to bind to the unix socket, so I'm really not sure what's going on here.
