From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Fri, 29 May 2026 09:59:12 +0000
Message-ID: <512018.rc3323581279@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.0273aad11395@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.0273aad11395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3323581279
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py

Minor nit but I think we shouldn't be storing this in args (since this is not actually a flag). However I also don't have a better solution for now since this is the only shared "model" we have in the system, we probably need to abstract this someway in a new model, but not something that needs to be done in this PR.
