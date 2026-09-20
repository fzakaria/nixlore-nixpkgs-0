From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Sun, 20 Sep 2026 19:52:57 +0000
Message-ID: <557896.c5752249665@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5752249665
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.warnOnInstantiate` does not work on non-derivation attributes, causes eval failures on `staging`. Proposed a possible fix as:
- https://github.com/NixOS/nixpkgs/pull/565323
