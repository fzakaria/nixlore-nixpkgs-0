From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.triton-bin: 3.5.1 -> 3.6.0; python3Packages.torch-bin: 2.9.1 -> 2.10.0
Date: Thu, 22 Jan 2026 11:10:05 +0000
Message-ID: <482451.c3783829156@nixpkgs.nixlore.dev>
In-Reply-To: <482451@nixpkgs.nixlore.dev>
References: <482451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482451#issuecomment-3783829156
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> torch: maybe new dep on cuda-bindings?

Opened https://github.com/NixOS/nixpkgs/pull/482638.



> triton: propagatedBuildInputs can be dropped entirely, at least they are not in `result/lib/python3.13/site-packages/triton-3.6.0.dist-info/METADATA`

Indeed, removed.



> Ideally someone should test this on proper cuda.

I was able to run the basic GPU training test on my system.
