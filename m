From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 38.0.3 -> 38.0.4
Date: Sun, 01 Mar 2026 19:12:12 +0000
Message-ID: <495474.c3980810593@nixpkgs.nixlore.dev>
In-Reply-To: <495474@nixpkgs.nixlore.dev>
References: <495474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495474#issuecomment-3980810593
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nekowinston, yeah, while I was at it I bumped this one but it's not related to the CVE's as you mentioned. I'm not sure why 38 didn't get a patched release whereas 24 and 36 did, but I bumped it regardless.

Although 39 [didn't include many breaking changes](https://github.com/bytecodealliance/wasmtime/releases/tag/v39.0.0), I think it's a bold call to bump the major mid-release.
