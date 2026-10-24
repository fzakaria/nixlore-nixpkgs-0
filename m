From: "gruvery-systems" <gruvery-systems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Sat, 24 Oct 2026 13:54:59 +0000
Message-ID: <569250.rc4367330458@nixpkgs.nixlore.dev>
In-Reply-To: <569250.rc4367244481@nixpkgs.nixlore.dev>
References: <569250@nixpkgs.nixlore.dev> <569250.rc4367244481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250#discussion_r4367330458
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/limine/uefi.nix b/nixos/tests/limine/uefi.nix

Good point. I’ll restore the existing UEFI smoke test and move the stable-entry regression checks into a separate `stableEntry` test, following the existing Limine test structure.
