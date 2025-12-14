From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey: relax hidapi python dep to fix build
Date: Sun, 14 Dec 2025 11:56:04 +0000
Message-ID: <470692.c3650779927@nixpkgs.nixlore.dev>
In-Reply-To: <470692@nixpkgs.nixlore.dev>
References: <470692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470692#issuecomment-3650779927
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you don't run tests, the package may break at any time in case hidapi updates. Shipping a package with broken functionality is worse than failing to build.

I understand and agree with that in principle, but if you look at the actual tests that they run in CI, there is a single doctest that tests a method to pad a string to a given length, that seems to be the extent of the current tests that they have.

So I really don't think it's worth blocking this PR on that, as it doesn't test any real functionality or dependencies.
