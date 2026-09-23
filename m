From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] girara: 2026.02.04 -> 2026.07.18
Date: Wed, 23 Sep 2026 13:26:10 +0000
Message-ID: <555841.c5795683425@nixpkgs.nixlore.dev>
In-Reply-To: <555841@nixpkgs.nixlore.dev>
References: <555841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555841#issuecomment-5795683425
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the intent of my review was `(lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)`, which jointly respects cross and tell future contributors how to enable the checks again should they want to
