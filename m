From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 580.142 -> 580.173.02 (backport to release-26.05)
Date: Sun, 05 Jul 2026 19:08:53 +0000
Message-ID: <538400.c4887263851@nixpkgs.nixlore.dev>
In-Reply-To: <538400@nixpkgs.nixlore.dev>
References: <538400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538400#issuecomment-4887263851
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @S0AndS0 it worked as well for me.. I had a simple patch [skiinganchor/config@ca3a02c](https://github.com/skiinganchor/config/commit/ca3a02cb13c79b6d0c00a070933d52eedfba5b7b)

I was being un-smart :facepalm: did a reboot and now am getting much joy!
```
[s0ands0@hostname ~]$ nvidia-smi
Sun Jul  5 12:07:37 2026
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 580.173.02             Driver Version: 580.173.02     CUDA Version: 13.0     |
+-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce GTX 960M        Off |   00000000:02:00.0 Off |                  N/A |
| N/A   49C    P8            N/A  /  200W |       8MiB /   4096MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|    0   N/A  N/A            2202    C+G   ...s-kwin-6.7.2/bin/kwin_wayland          3MiB |
+-----------------------------------------------------------------------------------------+
```
