From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamplsolver: fix build on non-trapping FP architectures
Date: Fri, 09 Jan 2026 07:04:20 +0000
Message-ID: <478259.c3727486443@nixpkgs.nixlore.dev>
In-Reply-To: <478259@nixpkgs.nixlore.dev>
References: <478259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478259#issuecomment-3727486443
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For riscv64-linux, sure, I've checked that libamplsolver fails to build there without `-DNO_fpu_control`.

For Musl on exotic platforms (apparently, x86_64-linux and aarch64-linux do not need the flag), I would say it's not worth the effort...
