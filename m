From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 17 May 2026 21:47:59 +0000
Message-ID: <453557.r4306336110@nixpkgs.nixlore.dev>
In-Reply-To: <453557@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#pullrequestreview-4306336110
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the VM test on aarch64 and x86_64, as well as actually defined `systemd.settings.Manager.NoNewPrivileges = true;` in the VM test (the final goal of all this).

Seems to be in a decent enough shape to be functional, though upstream very much still feels beta-ish, it is probably a bad idea to be running this in production environments *for now*.

Pinging @emilazy who said she *may, maybe, time permitting* take a stab at a review.
