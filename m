From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: de-vendor lcms2, zstd, sqlite, libz
Date: Sat, 01 Aug 2026 16:36:51 +0000
Message-ID: <545634.c5152352265@nixpkgs.nixlore.dev>
In-Reply-To: <545634@nixpkgs.nixlore.dev>
References: <545634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545634#issuecomment-5152352265
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice, what's the size difference out of interest?

In total, this PR reduces the size by slightly more than 2 MB. Just the libz library clocks in at maybe 100 KB or so. (all on x86_64-linux)
https://hydra.nixos.org/job/nixpkgs/unstable/deno.x86_64-linux
