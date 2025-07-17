From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gcc15 on aarch64-darwin
Date: Thu, 17 Jul 2025 05:37:01 +0000
Message-ID: <425992.c3082610861@nixpkgs.nixlore.dev>
In-Reply-To: <425992@nixpkgs.nixlore.dev>
References: <425992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425992#issuecomment-3082610861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/gcc15.aarch64-darwin

It also fails on nixpkgs master, but with a different log:
https://hydra.nixos.org/job/nixpkgs/trunk/gcc15.aarch64-darwin

x86_64-darwin seems fine on both branches.
