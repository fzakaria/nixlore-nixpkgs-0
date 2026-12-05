From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sat, 05 Dec 2026 22:20:08 +0000
Message-ID: <598096.c7446592033@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7446592033
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Requires the `crypto-openssl` or `crypto-rust` backend. We build all of these with `crypto-nettle`, which has no PQC support

note nettle has merged pqc (ntru and mlkem) upstream in master, but no tagged release. Also we are stuck on nettle 3.x in nixpkgs right now and should probably migrate soon-ish to switch to pqc nettle once that becomes available.
