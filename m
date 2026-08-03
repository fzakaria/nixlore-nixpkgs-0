From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/asusd: restore declarative configs on restart
Date: Mon, 03 Aug 2026 14:16:57 +0000
Message-ID: <548037.c5167546790@nixpkgs.nixlore.dev>
In-Reply-To: <548037@nixpkgs.nixlore.dev>
References: <548037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548037#issuecomment-5167546790
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this what we actually want? I see 2 issues with this

1. What if people want to decouple thier configs and test them without having to reinstall? It can be good at the initial setup for the config files are pretty time consuming.
2. What if the there is an upgrade to this package and the daemon updates the config files then checks if they have been updated? This could cause a boot loop a brick a lot of systems.

Otherwise, I think this is great, and probably what it should have been in the first place.
