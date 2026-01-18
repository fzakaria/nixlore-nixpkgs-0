From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwq: init at 0.0.11
Date: Sun, 18 Jan 2026 15:46:53 +0000
Message-ID: <481315.r3675556299@nixpkgs.nixlore.dev>
In-Reply-To: <481315@nixpkgs.nixlore.dev>
References: <481315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481315#pullrequestreview-3675556299
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

question (non-blocking): 

Upstream using `CGO_ENABLED=0`. Is it okay to use `CGO_ENABLED=1` for this package?


https://github.com/NixOS/nixpkgs/blob/bf10851c5ef7ec4371865c5ee565812cbbd43265/doc/languages-frameworks/go.section.md?plain=1#L278

https://github.com/d-kuro/gwq/blob/ba6d8a32e265748d7b38f459e37d0f8e20fe3ee5/.goreleaser.yaml#L21
