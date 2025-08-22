From: "m-gasser" <m-gasser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Fri, 22 Aug 2025 14:58:33 +0000
Message-ID: <431811.c3214677369@nixpkgs.nixlore.dev>
In-Reply-To: <431811@nixpkgs.nixlore.dev>
References: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811#issuecomment-3214677369
X-GitHub-Login: m-gasser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install dotnet 10 yesterday, and applying the new config just hung with CPUs idle. Today I tried again and got the segmentation fault described in this issue twice. The 3rd time it worked however!

> Could you give more info about the systems you're reproducing this on? It does seem to be the worker processes crashing, so maybe it's somehow related to concurrency.

My machine is Ryzen 9 7950X3D with 64GB RAM.
