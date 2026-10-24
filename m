From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ncps
Date: Sat, 24 Oct 2026 08:43:23 +0000
Message-ID: <574569.c6382133024@nixpkgs.nixlore.dev>
In-Reply-To: <574569@nixpkgs.nixlore.dev>
References: <574569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574569#issuecomment-6382133024
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra built it: https://hydra.nixos.org/build/350387602. Also building it on the aarch64 nix-community builder works.

I only observed this failure on my RPi5, and I can reproduce it with `nix build nixpkgs/047cc9d218685787abfce187cebb9cc41e2d46eb#ncps --rebuild`.
