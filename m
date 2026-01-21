From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/networking.ipvlan
Date: Wed, 21 Jan 2026 18:11:39 +0000
Message-ID: <482315.c3780276569@nixpkgs.nixlore.dev>
In-Reply-To: <482315@nixpkgs.nixlore.dev>
References: <482315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482315#issuecomment-3780276569
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be very similar if not identical to `networking.macvlan`, so it can be implemented by just duplicating the code. I've never used one, can you write a test? (see nixos/tests/networking/networkd-and-scripted.nix)
