From: "koxu1996" <koxu1996@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb: support aarch64-darwin
Date: Wed, 15 Jul 2026 07:01:34 +0000
Message-ID: <541795.c4977792286@nixpkgs.nixlore.dev>
In-Reply-To: <541795@nixpkgs.nixlore.dev>
References: <541795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541795#issuecomment-4977792286
X-GitHub-Login: koxu1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on `x86_64-linux`: after the fix, `foundationdb`'s `.drv` is byte-for-byte identical to base and substitutes from `cache.nixos.org` again — Linux is untouched. 👍
