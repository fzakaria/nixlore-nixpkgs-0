From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipu7: init
Date: Fri, 17 Jul 2026 07:09:57 +0000
Message-ID: <542085.r4720104065@nixpkgs.nixlore.dev>
In-Reply-To: <542085@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085#pullrequestreview-4720104065
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried to apply these commits on top of nixos-26.05, but got compile errors during linkage and this https://github.com/pseudocc/nixpkgs/commit/9b0fa8f6c3dd2ced8a8c09e2d0f1c678359d4d4e could fix the build.

> /nix/store/39lyf5g2iz4jd2r6q4g5whk9vw09zglj-binutils-2.46/bin/ld.bfd: JsonCommonParser.cpp:(.text+0x363): undefined reference to `Json::Value::isMember(char const*) const'
