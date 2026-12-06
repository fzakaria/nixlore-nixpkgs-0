From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: run pre/post hooks automatically
Date: Sun, 06 Dec 2026 05:16:02 +0000
Message-ID: <576327.c7452145470@nixpkgs.nixlore.dev>
In-Reply-To: <576327@nixpkgs.nixlore.dev>
References: <576327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576327#issuecomment-7452145470
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expected breaking change here is that if someone deliberately omitted the pre/post hook, they would now have to override the hooks themselves. Most likely that is more correct; whatever they did in the phase likely belonged in the pre/post hook istead.
LGTM
