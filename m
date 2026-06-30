From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: add xtensa + esp
Date: Tue, 30 Jun 2026 21:01:56 +0000
Message-ID: <537158.c4847882859@nixpkgs.nixlore.dev>
In-Reply-To: <537158@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158#issuecomment-4847882859
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... I used  a simple flake and it seems to fail wihth an infinite recursion error on both aarch64-darwin and x86_64-linux.

https://github.com/theoparis/esp32/blob/fcf5ad6eebd6e753afd489d29fb9ad8d16aae283/flake.nix

I think the meson splicing issue is still present from when I was testing my own PR, since the recursion error log mentions pythonOnBuildForHost and a bunch of other python code.  I believe https://github.com/NixOS/nixpkgs/pull/424913 has a potential solution but it hasn't been worked on lately.
