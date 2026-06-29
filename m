From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: requireSageTests defaults to true, forcing sage-tests builds
Date: Mon, 29 Jun 2026 18:45:03 +0000
Message-ID: <536700.c4835855451@nixpkgs.nixlore.dev>
In-Reply-To: <536700@nixpkgs.nixlore.dev>
References: <536700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536700#issuecomment-4835855451
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I haven't encountered another package in nixpkgs that unconditionally builds its test derivation as part of the package itself, which is why this behavior stood out to me.

Typical behaviour is to build tests by default inside the same derivation.
