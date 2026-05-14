From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: linux: enable 3-stage internal bootstrap for final-stage GCC
Date: Thu, 14 May 2026 00:59:05 +0000
Message-ID: <519966.c4446406455@nixpkgs.nixlore.dev>
In-Reply-To: <519966@nixpkgs.nixlore.dev>
References: <519966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519966#issuecomment-4446406455
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing — you are correct, and on re-reading I had this architecturally backwards. We deliberately replaced GCC's internal 3-stage bootstrap with a Nix-driven external equivalent.

Thanks for the catch — and for #209870 itself, which I should have read before opening this.
