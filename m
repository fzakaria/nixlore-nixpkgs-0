From: "babeuh" <babeuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: fix updateScript
Date: Sat, 07 Mar 2026 00:43:58 +0000
Message-ID: <497406.rc2898539514@nixpkgs.nixlore.dev>
In-Reply-To: <497406.patch.69f9fe2c66ba@nixpkgs.nixlore.dev>
References: <497406@nixpkgs.nixlore.dev> <497406.patch.69f9fe2c66ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497406#discussion_r2898539514
X-GitHub-Login: babeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix

It's not just on your end, I propose we replace it with something like this
```suggestion
      sed -i "s/id = \"[0-9]*\"/id = \"$id\"/" ./pkgs/by-name/mu/${finalAttrs.pname}/package.nix
```
