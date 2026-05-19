From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Tue, 19 May 2026 07:09:11 +0000
Message-ID: <493084.c4485272239@nixpkgs.nixlore.dev>
In-Reply-To: <493084@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084#issuecomment-4485272239
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know we have users of powerpc64-unknown-linux-gnuabielfv2 (https://github.com/NixOS/nixpkgs/pull/451088#issuecomment-3446670220, CC @minijackson), and people who IIRC would prolly prefer for us to have gnuabielfv2 as our default ABI again (CC @amaanq). I'm fine with ELFv1 myself, but I can test ELFv2 stuff on hardware, so I don't mind doing a *little* bit of work to support it.
