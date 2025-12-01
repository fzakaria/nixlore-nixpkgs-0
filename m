From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: buildLayeredImage fails due to missing $stdenv
Date: Mon, 01 Dec 2025 08:35:27 +0000
Message-ID: <455236.c3595267928@nixpkgs.nixlore.dev>
In-Reply-To: <455236@nixpkgs.nixlore.dev>
References: <455236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455236#issuecomment-3595267928
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a similar report in #459461. In that case it seemed to get resolved by restarting the nix-daemon.

I'm also seeing the problem (but using some old versions of nix: nix 2.24.10, nix-daemon 2.3.4 even) and restarting nix-daemon does not fix it for me.
