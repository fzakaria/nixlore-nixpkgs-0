From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.hipblaslt
Date: Fri, 14 Nov 2025 17:19:12 +0000
Message-ID: <461330.c3533777322@nixpkgs.nixlore.dev>
In-Reply-To: <461330@nixpkgs.nixlore.dev>
References: <461330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461330#issuecomment-3533777322
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm I get an OOM error as well and the build fails on my local system with 128GB of memory and 64GB of swap.

That's surprising, that should be enough. Was it running at the same time as other ROCm jobs? Many of them are expensive to build so you might need to reduce -j.
From my testing 64G RAM + ~30G free space for the build tmp dir is ok for hipblaslt.
