From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-tvm-ffi: build torch-c-dlpack-ext C extension
Date: Wed, 01 Apr 2026 23:07:02 +0000
Message-ID: <504334.c4173482345@nixpkgs.nixlore.dev>
In-Reply-To: <504334@nixpkgs.nixlore.dev>
References: <504334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504334#issuecomment-4173482345
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next step is to package `quack-kernels`, but we don't have `python3Packages.nvidia-cutlass-dsl`. Maybe we can re-use `cudaPackages.cutlass` which builds the python bindings by default. (cc @ConnorBaker)
