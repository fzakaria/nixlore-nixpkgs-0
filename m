From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2026d -> 2026e
Date: Tue, 03 Nov 2026 19:07:12 +0000
Message-ID: <568533.c6612989552@nixpkgs.nixlore.dev>
In-Reply-To: <568533@nixpkgs.nixlore.dev>
References: <568533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568533#issuecomment-6612989552
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhm, this fails to build...
> 
> `nix log /nix/store/ibvg1vl5f2vb5567jqgcysxqh1gfh1w5-tzdata-2026e.drv`

Yeah, was a testsuite time bomb. Fixed in https://github.com/NixOS/nixpkgs/pull/582577
