From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sat, 14 Nov 2026 23:40:12 +0000
Message-ID: <588386.rc4576230172@nixpkgs.nixlore.dev>
In-Reply-To: <588386.rc4576189123@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev> <588386.rc4576189123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#discussion_r4576230172
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix

This is in general an outstanding problem. Some solutions have been proposed (and somewhat settled upon) in #537188, but it still needs implementation work. I generally think it's not the biggest problem for Go though.. most of the inputs aren't really something that I'd expect to be overriden basically ever. `overrideAttrs` support is the more important thing, and that still works fine.
