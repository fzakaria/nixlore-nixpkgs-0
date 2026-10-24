From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Sat, 24 Oct 2026 15:22:21 +0000
Message-ID: <576986.c6385957292@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6385957292
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's using `golang.org/x/crypto/x509roots/fallback`. I don't know enough about Go crypto/builds/packaging to know how to replace it (or if we can), but @zimbatm has made several PRs patching some uses out of Go code:
- https://github.com/NixOS/nixpkgs/pull/576507
- https://github.com/NixOS/nixpkgs/pull/576534
