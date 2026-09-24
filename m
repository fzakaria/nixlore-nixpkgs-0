From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: replace get_generations with a shell-based approach
Date: Thu, 24 Sep 2026 18:19:19 +0000
Message-ID: <560972.rc4096983803@nixpkgs.nixlore.dev>
In-Reply-To: <560972.rc4091880729@nixpkgs.nixlore.dev>
References: <560972@nixpkgs.nixlore.dev> <560972.rc4091880729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560972#discussion_r4096983803
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py

No, other things use `os` in this file (e.g., `os.getenv`).
