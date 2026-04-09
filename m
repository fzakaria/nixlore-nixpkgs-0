From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: build with nvshmem support
Date: Thu, 09 Apr 2026 10:38:09 +0000
Message-ID: <508278.c4213490305@nixpkgs.nixlore.dev>
In-Reply-To: <508278@nixpkgs.nixlore.dev>
References: <508278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508278#issuecomment-4213490305
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❮ ldd result/lib/python3.13/site-packages/torch/lib/libtorch_cuda.so | grep libnvshmem
        libnvshmem_host.so.3 => /nix/store/mwnnxl8m43np3z7r62rhc1gjmhasa1zd-cuda12.9-libnvshmem-3.6.5-0/lib/libnvshmem_host.so.3 (0x00007fdd0ee47000)
```
