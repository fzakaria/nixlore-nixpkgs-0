From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: do not leak outputName out of loop
Date: Mon, 18 May 2026 16:39:12 +0000
Message-ID: <521547.c4479782067@nixpkgs.nixlore.dev>
In-Reply-To: <521547@nixpkgs.nixlore.dev>
References: <521547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521547#issuecomment-4479782067
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smoke tested by building `sudo` and `hello` (on `x86_64-linux`, not that it should matter).
