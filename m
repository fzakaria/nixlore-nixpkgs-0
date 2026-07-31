From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bind: 9.20.24 -> 9.20.26, fix tests, enable structuredAttrs, adopt
Date: Fri, 31 Jul 2026 04:30:30 +0000
Message-ID: <536032.c5139277988@nixpkgs.nixlore.dev>
In-Reply-To: <536032@nixpkgs.nixlore.dev>
References: <536032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536032#issuecomment-5139277988
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tests are failing on loongarch64-linux: https://hydra.nix4loong.cn/job/nixpkgs/staging-next/bind

Could you add `!isLoongArch64` to `doCheck`? I can open a PR if necessary.
