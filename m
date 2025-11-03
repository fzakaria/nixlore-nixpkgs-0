From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen: fix linker errors in darwin build
Date: Mon, 03 Nov 2025 22:17:01 +0000
Message-ID: <458211.r3413145937@nixpkgs.nixlore.dev>
In-Reply-To: <458211@nixpkgs.nixlore.dev>
References: <458211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458211#pullrequestreview-3413145937
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, i did a build on `aarch64-linux` `pkgsLLVM.doxygen`, and that one is actually *not* broken. (I did encounter a test fail of `catch2_3` along the way, but i bodged that with a `doCheck = false` to test)

So whatever is going on, there is more nuance to it than just compiler support. Still, this fix is good enough for now, does seem to work.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
