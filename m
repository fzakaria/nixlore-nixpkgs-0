From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tokenspeed-{mla,triton}: init
Date: Sun, 28 Jun 2026 16:01:53 +0000
Message-ID: <527879.c4826635863@nixpkgs.nixlore.dev>
In-Reply-To: <527879@nixpkgs.nixlore.dev>
References: <527879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527879#issuecomment-4826635863
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The path produced by `tokenspeed-triton-llvm` seems to be about 6 GB on Hydra: https://hydra.nixos.org/build/331523582#tabs-details
> 
> I'm not sure how this one passed, but our normal limit 4 GiB (of NAR size summed over the outputs, unfortunately it measures uncompressed size) Maybe some temporary glitch, as here it failed: https://hydra.nixos.org/build/332655299#tabs-buildsteps

@Prince213 do you have some bandwidth to have a look at that?
