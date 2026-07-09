From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immichframe: add version attribute
Date: Thu, 09 Jul 2026 20:54:09 +0000
Message-ID: <540097.c4929435278@nixpkgs.nixlore.dev>
In-Reply-To: <540097@nixpkgs.nixlore.dev>
References: <540097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540097#issuecomment-4929435278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to get the nixpkgs update bot working with this package. If anyone knows a better way to test this other than pushing this and praying, please let me know.

`nix-shell maintainers/scripts/update.nix --argstr package immichframe`
