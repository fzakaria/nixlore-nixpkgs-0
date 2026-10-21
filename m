From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undock: 0.14.0 -> 0.14.1
Date: Wed, 21 Oct 2026 13:11:08 +0000
Message-ID: <576819.c6316908920@nixpkgs.nixlore.dev>
In-Reply-To: <576819@nixpkgs.nixlore.dev>
References: <576819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576819#issuecomment-6316908920
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I approved it to keep the version parity with upstream, but in our case this is a no-op

> This release is built with Go 1.26.10 to address [CVE-2026-111943](https://go.dev/issue/82345).

We are not building with the upstream go toolchain, so this is functionally equivalent to version 0.14.0
