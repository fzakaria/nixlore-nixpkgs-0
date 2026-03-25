From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmalloc: init at 0.7.4
Date: Wed, 25 Mar 2026 06:48:15 +0000
Message-ID: <500360.c4124200992@nixpkgs.nixlore.dev>
In-Reply-To: <500360@nixpkgs.nixlore.dev>
References: <500360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500360#issuecomment-4124200992
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems this hack could let this package build successfully on aarch64-linux(cross-compile) and x86_64-linux, I don't have darwin devices by my hand so please check it for me.

According to https://github.com/microsoft/snmalloc/blob/main/docs/BUILDING.md , change stdenv -> clangStdenv, now these tricky flags could be deleted.
