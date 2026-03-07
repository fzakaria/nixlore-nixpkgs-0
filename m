From: "babeuh" <babeuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: fix updateScript
Date: Sat, 07 Mar 2026 01:12:54 +0000
Message-ID: <497406.rc2898596595@nixpkgs.nixlore.dev>
In-Reply-To: <497406.rc2898539514@nixpkgs.nixlore.dev>
References: <497406@nixpkgs.nixlore.dev> <497406.rc2898539514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497406#discussion_r2898596595
X-GitHub-Login: babeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix

These comands to update the id and the version+hash did work when I tried them (and gave the correct values), so they should be good

I use `nix-shell maintainers/scripts/update.nix --argstr package <packagename>` to test
