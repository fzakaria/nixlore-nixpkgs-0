From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fixed-point args for derivation builders
Date: Mon, 06 Apr 2026 21:13:50 +0000
Message-ID: <489490.c4195035869@nixpkgs.nixlore.dev>
In-Reply-To: <489490@nixpkgs.nixlore.dev>
References: <489490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489490#issuecomment-4195035869
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Someone is welcome to do that. They do not fit in the "typical" pattern of being a function of type `AttrSet -> Derivation` then modified to be `AttrSet | (AttrSet -> AttrSet) -> Derivation`. It can be done though modifying them to be something like `str -> AttrSet | (AttrSet -> AttrSet) -> Derivation`

Just to shorten this overall it will be `(Str | Attr) -> Attr -> Derviation` right?
