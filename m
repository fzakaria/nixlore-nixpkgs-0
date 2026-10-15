From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: use nix-env --list-generations everywhere
Date: Thu, 15 Oct 2026 20:35:38 +0000
Message-ID: <567183.c6201742604@nixpkgs.nixlore.dev>
In-Reply-To: <567183@nixpkgs.nixlore.dev>
References: <567183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567183#issuecomment-6201742604
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @RaitoBezarius since you're from Lix team, I think it is important that you folks be aware that `nixos-rebuild-ng` will eventually assume that https://github.com/NixOS/nix/pull/16523 is fixed and if you haven't done already you should probably backport this fix.
