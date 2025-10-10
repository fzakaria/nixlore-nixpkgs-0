From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen: remove unused patch
Date: Fri, 10 Oct 2025 19:40:01 +0000
Message-ID: <449532.c3392070759@nixpkgs.nixlore.dev>
In-Reply-To: <449532@nixpkgs.nixlore.dev>
References: <449532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449532#issuecomment-3392070759
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch https://github.com/NGSolve/netgen/pull/197/commits/1d93dfba00f224787cfc2cde1af2ab5d7f5b87f7.patch
does not affect compiling netgen itself but rather downstream ngsolve (ngsolve not in nixpkgs yet). 
I would consider this url an unstable link, hence remove this patch and backport to 25.05.
