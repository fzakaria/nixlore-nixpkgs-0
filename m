From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: use bash without readline
Date: Sat, 13 Dec 2025 05:30:12 +0000
Message-ID: <470300.c3648952129@nixpkgs.nixlore.dev>
In-Reply-To: <470300@nixpkgs.nixlore.dev>
References: <470300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470300#issuecomment-3648952129
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ result/bin/nix-prefetch-darcs https://smeder.ee/~toastal/test-delete.darcs | jq --tab
{
	"repository": "https://smeder.ee/~toastal/test-delete.darcs",
	"weak-hash": "9168dfb6fd8cd980513d983b1ba0841ab67ff31a",
	"context": "/nix/store/mafyzlsdzqhxbma6b0cfnr1jwkpry9s9-fetchdarcs-context.txt",
	"date": "2025-09-03T12:38:40Z",
	"path": "/nix/store/4r5saywxlhd1x2fn03cqqvakck1x8523-fetchdarcs",
	"sha256": "0hrsa78q2nzfd2awgfn34c0qsbcfybpnwx039asa4pc51s8yb52y",
	"hash": "sha256-XpTlkQ6FXaK0SgN0bu/yji2NASPDuseVaO5bgdFROkM="
}
```

And it runs too as expected.
