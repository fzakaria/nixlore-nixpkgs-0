From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Detect ELF ABI version for bpf build on powerpc64
Date: Wed, 23 Jul 2025 08:24:22 +0000
Message-ID: <426919.c3106468825@nixpkgs.nixlore.dev>
In-Reply-To: <426919@nixpkgs.nixlore.dev>
References: <426919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426919#issuecomment-3106468825
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to explain: Our philosophy is to only accept patches that are required to make systemd work with the nix package manager and the nix store. This way we keep our maintenance burden low. If this is fixing a bug in systemd then I would highly prefer you either open an issue or a pull request there.
