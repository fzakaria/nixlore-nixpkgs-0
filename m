From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: reduce runtime closures of CUDA packages
Date: Wed, 04 Nov 2026 17:34:06 +0000
Message-ID: <573995.c6637519214@nixpkgs.nixlore.dev>
In-Reply-To: <573995@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995#issuecomment-6637519214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think onnxruntime is the only thing that significantly changed in my deployment:

```
cuda13.4-cuda_nvcc: 1.6 MiB
ollama: 56.0 KiB
python3.14-onnxruntime: 142.1 MiB
```
