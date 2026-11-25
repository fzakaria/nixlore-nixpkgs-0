From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libapparmor: fix python bindings detection when cross-compiling
Date: Wed, 25 Nov 2026 12:39:03 +0000
Message-ID: <592986.r6057741838@nixpkgs.nixlore.dev>
In-Reply-To: <592986@nixpkgs.nixlore.dev>
References: <592986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592986#pullrequestreview-6057741838
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't make sense to me. `pkgsCross.aarch64-multiplatform.libapparmor` (or `pkgsCross.aarch64-multiplatform.python3Packages.libapparmor`) both works perfectly fine. I can't seem to check `pkgsCross.musl64.libapparmor` due to failing sqlite, and `pkgsMusl.libapparmor` also works. And i'd rather not disable this until i understand the actual issue you are running into.
