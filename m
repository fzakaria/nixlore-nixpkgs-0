From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tokenspeed-{mla,triton}: init
Date: Thu, 25 Jun 2026 12:12:19 +0000
Message-ID: <527879.c4799068770@nixpkgs.nixlore.dev>
In-Reply-To: <527879@nixpkgs.nixlore.dev>
References: <527879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527879#issuecomment-4799068770
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path produced by `tokenspeed-triton-llvm` seems to be about 6 GB on Hydra: https://hydra.nixos.org/build/331523582#tabs-details

I'm not sure how this one passed, but our normal limit is 4 GiB (of NAR size summed over the outputs, unfortunately it measures uncompressed size)  Maybe some temporary glitch, as here it failed: https://hydra.nixos.org/build/332655299#tabs-buildsteps
