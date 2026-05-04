From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpc: 1.78.1 -> 1.80.0
Date: Mon, 04 May 2026 12:04:05 +0000
Message-ID: <505044.c4370862221@nixpkgs.nixlore.dev>
In-Reply-To: <505044@nixpkgs.nixlore.dev>
References: <505044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505044#issuecomment-4370862221
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find it unlikely that someone has tried that.  `pkgsi686Linux` is generally on a rather low tier nowadays, and `pkgsi686Linux.grpc` doesn't even seem transitively contained in the current Hydra jobs (and we have really lots of them, summed across all platforms).
