From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/account-utils, nixos/accounts-daemon: add NSS library path to services
Date: Sun, 27 Sep 2026 08:01:07 +0000
Message-ID: <565369.c5854023217@nixpkgs.nixlore.dev>
In-Reply-To: <565369@nixpkgs.nixlore.dev>
References: <565369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565369#issuecomment-5854023217
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. I still believe LD_LIBRARY_PATH on random services is the wrong approach, because you don't want to load random crud, but it is the best solution we have currently available without much hassle.
