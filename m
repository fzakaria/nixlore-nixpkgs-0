From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: nvidia container runtime (--gpus all) broken on NixOS 25.11 and master
Date: Tue, 16 Dec 2025 17:24:38 +0000
Message-ID: <467809.c3661619811@nixpkgs.nixlore.dev>
In-Reply-To: <467809@nixpkgs.nixlore.dev>
References: <467809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467809#issuecomment-3661619811
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24.11 is indeed the most recent version of NixOS where this works for me. This is a run on the same machine and the latest commit in 24.11:
```
[root@meshify-ml:~]# docker run --rm --gpus all -it ubuntu:latest nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 3090 (UUID: GPU-4adbc90b-411e-0911-b1b1-87132ae26cfa)
```
