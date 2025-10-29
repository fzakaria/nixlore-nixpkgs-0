From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.bitsandbytes
Date: Wed, 29 Oct 2025 15:27:53 +0000
Message-ID: <456713.c3462245158@nixpkgs.nixlore.dev>
In-Reply-To: <456713@nixpkgs.nixlore.dev>
References: <456713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456713#issuecomment-3462245158
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar with cuda but `cudaPackages.libcublas.lib` does contain `libcublasLt.so`, `.include` does contain `cublasLt.h`, but `.dev` only contains `share/pkgconfig/cublas{,-12.8}.pc`

Because of how we provide the deps to `nvcc` pkg-config things don't matter much right now.

After adjusting things I had to take similar steps with `libcusparse`. Opening a PR soon.
