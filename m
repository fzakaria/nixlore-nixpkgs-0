From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nftables
Date: Wed, 28 Jan 2026 22:57:13 +0000
Message-ID: <478048.c3814351518@nixpkgs.nixlore.dev>
In-Reply-To: <478048@nixpkgs.nixlore.dev>
References: <478048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478048#issuecomment-3814351518
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build time-stamp feature had an issue, so it got reworked and then support for `SOURCE_DATE_EPOCH` was added.

- [ca86f206](https://git.netfilter.org/nftables/commit/?id=ca86f206c92704170a295b8dc7a41f6448835dde) build: support `SOURCE_DATE_EPOCH` for build time-stamp
- [b92571cc](https://git.netfilter.org/nftables/commit/?id=b92571cc59ce49fdd9fe2daac9350529adfb2424) build: generate build time-stamp once at configure
- [2a0ec8a7](https://git.netfilter.org/nftables/commit/?id=2a0ec8a7246e5c5eb85270e3d4de43e20a00c577) build: simplify the instantation of nftversion.h
