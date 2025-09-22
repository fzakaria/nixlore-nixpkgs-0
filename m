From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flint, ntl: Fix pkgsStatic builds, clean-up derivations
Date: Mon, 22 Sep 2025 15:22:17 +0000
Message-ID: <445050.c3319706227@nixpkgs.nixlore.dev>
In-Reply-To: <445050@nixpkgs.nixlore.dev>
References: <445050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445050#issuecomment-3319706227
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [Firedrake is failing on master right now](https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.firedrake.x86_64-linux), so that seems expected
- Unsure about msolve. 
- Darwin failures are unrelated to this, they are just impurities in the build environment

I'm investigating the Sage failure.
