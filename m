From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sun, 15 Nov 2026 00:06:07 +0000
Message-ID: <588386.rc4576319145@nixpkgs.nixlore.dev>
In-Reply-To: <588386.rc4576189123@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev> <588386.rc4576189123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#discussion_r4576319145
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix

is it the same? that issue is about making it *worse* to override, but here, i can't figure out if it's overrideable at all.

i think im fine with leaving it as you have, especially if it's just less ergonomic, but that's not a solid opinion. happy to hear others' thoughts.
