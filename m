From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vt: init at unstable-c6bd159
Date: Tue, 03 Nov 2026 08:54:28 +0000
Message-ID: <581291.c6599372556@nixpkgs.nixlore.dev>
In-Reply-To: <581291@nixpkgs.nixlore.dev>
References: <581291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581291#issuecomment-6599372556
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, this looks good to me. It actually even builds way faster now! Now, we need to find someone to approve this.

Yes, thanks to compiling in parallel with `make CXX=${stdenv.cc.targetPrefix}c++ -j$NIX_BUILD_CORES` https://github.com/NixOS/nixpkgs/pull/581291/changes#diff-7666a3eaaf4f976062f5399f1e82dc91e84cac8ad89f642f88e8aa2da2b1362aR59
