From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adios2: 2.10.2 -> 2.11.0
Date: Tue, 25 Nov 2025 19:26:11 +0000
Message-ID: <463788.c3577234348@nixpkgs.nixlore.dev>
In-Reply-To: <463788@nixpkgs.nixlore.dev>
References: <463788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463788#issuecomment-3577234348
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~adios2 v2.11.0 looks very ill on darwin~~ python313Packages.fenics-dolfinx known failure on darwin https://hydra.nixos.org/build/314493233/nixlog/4

The failure was introduced by staging-next 2025-11-02 , SIGTRAP in generated JIT code, hard to debug.
