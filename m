From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cross: Add 64-bit big-endian POWER
Date: Sun, 16 Nov 2025 14:15:28 +0000
Message-ID: <443234.c3538799467@nixpkgs.nixlore.dev>
In-Reply-To: <443234@nixpkgs.nixlore.dev>
References: <443234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443234#issuecomment-3538799467
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#462247 will fix `pkgsCross.ppc64-elfv2.haskellPackages.hello`, but needs some work still. ~~Might also fix ppc64-musl, haven't tried that yet though.~~ Checked, also fixes `pkgsCross.ppc64-musl.haskellPackages.hello`.
