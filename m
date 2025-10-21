From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-x11: Nvidia drivers fail to unpack
Date: Tue, 21 Oct 2025 20:49:16 +0000
Message-ID: <451980.c3429504361@nixpkgs.nixlore.dev>
In-Reply-To: <451980@nixpkgs.nixlore.dev>
References: <451980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451980#issuecomment-3429504361
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce, evaluating that package with unstable resolves to `/nix/store/hgdnnln5njflsnps5qi2k5id4zh6npzm-nvidia-x11-580.95.05-6.12.53.drv` and that builds fine on my end.

What is the output of `nix show-derivation /nix/store/l2nxvs2j5fyf26ii9q6yqv3xawqxivps-nvidia-x11-580.95.05-6.12.52.drv`, and also the result of `ls -la /nix/store/f17j503nfcjnqhqfadkvbzv03gd0si71-NVIDIA-Linux-x86_64-580.95.05.run`
