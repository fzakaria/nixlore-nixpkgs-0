From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Sat, 12 Sep 2026 01:47:06 +0000
Message-ID: <552774.c5642638087@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5642638087
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm as excited by virtiofsd gains. But I am (partially) restoring dropped 9p support for Darwin here because unconditional removal broke a lot of workflows: https://github.com/NixOS/nixpkgs/pull/562444

It would be **helpful** if you tag @NixOS/darwin-core or @NixOS/darwin-maintainers in similar situations, so that we could chime in on important changes that affect the platform before merge.
