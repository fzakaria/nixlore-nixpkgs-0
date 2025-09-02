From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Tue, 02 Sep 2025 18:53:39 +0000
Message-ID: <437723.c3246444845@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3246444845
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there are a bunch of headers missing in the cudatoolkit derivation:

```
❯ \ls $(nix build '.#pkgsCuda.cudaPackages_13.cudatoolkit' --print-out-paths)/include/*.h
/nix/store/*-cuda-merged-13.0/include/fatbinary_section.h
```

Happy to help debug/contribute.
