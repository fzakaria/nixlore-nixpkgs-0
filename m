From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.libcublas: use standalone cuBLAS releases
Date: Tue, 27 Oct 2026 03:00:38 +0000
Message-ID: <574103.rc4384678648@nixpkgs.nixlore.dev>
In-Reply-To: <574103.patch.01837a1b53ec@nixpkgs.nixlore.dev>
References: <574103@nixpkgs.nixlore.dev> <574103.patch.01837a1b53ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574103#discussion_r4384678648
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/libcublas.nix b/pkgs/development/cuda-modules/packages/libcublas.nix

```suggestion
    homepage = "https://developer.nvidia.com/cublas";
    license = lib.licenses.nvidiaCudaRedist;
```
