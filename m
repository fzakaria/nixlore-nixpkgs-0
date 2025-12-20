From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.github: 4.5.0 -> 4.5.1
Date: Sat, 20 Dec 2025 05:01:10 +0000
Message-ID: <472388.rc2636786869@nixpkgs.nixlore.dev>
In-Reply-To: <472388.patch.63d093ac241c@nixpkgs.nixlore.dev>
References: <472388@nixpkgs.nixlore.dev> <472388.patch.63d093ac241c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472388#discussion_r2636786869
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/github/default.nix b/pkgs/development/ocaml-modules/github/default.nix

There is a patch https://github.com/NixOS/nixpkgs/blob/6aea433cd4bb90511f905fdab83c1bcb8cba234f/pkgs/development/ocaml-modules/github/unix.nix#L16-L22 that was introduced with [the yojson PR](https://github.com/NixOS/nixpkgs/pull/470071) that has to be dropped
