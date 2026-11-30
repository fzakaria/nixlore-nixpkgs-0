From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgconf-unwrapped: 3.0.10 -> 3.0.11
Date: Mon, 30 Nov 2026 21:50:24 +0000
Message-ID: <592578.c7292975207@nixpkgs.nixlore.dev>
In-Reply-To: <592578@nixpkgs.nixlore.dev>
References: <592578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592578#issuecomment-7292975207
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream calls this a security release, but we disagree; relying on untrusted .pc files is an absolutely bonkers threat model in our opinion, and it's just parsing as a DoS vector. this is, in our opinion, basically inconsequential in practice. we'll still ship this to unstable, but we do not think the breaking change (because the first item in the relnotes *is* a breaking change, and in fact [breaks plans we had in nixpkgs](https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-6956359784), despite it being a patch release) is worth backporting to the stable channel. others are welcome to overrule us on this, we don't feel super strongly, but it doesn't seem worth it for 26.11.
