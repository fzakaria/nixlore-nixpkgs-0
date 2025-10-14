From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add intel gpu docs
Date: Tue, 14 Oct 2025 23:14:00 +0000
Message-ID: <452052.rc2430722873@nixpkgs.nixlore.dev>
In-Reply-To: <452052.patch.fbe127d64183@nixpkgs.nixlore.dev>
References: <452052@nixpkgs.nixlore.dev> <452052.patch.fbe127d64183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452052#discussion_r2430722873
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -9,6 +9,7 @@ K3s is a simplified [Kubernetes](https://wiki.nixos.org/wiki/Kubernetes) version
>  ## Configuration Examples
>  
>  * [Nvidia GPU Passthru](docs/examples/NVIDIA.md)
> +* [Intel Discrete GPU Passthru](docs/examples/INTEL.md)

We can probably just change this to `Intel GPU Passthru` as the steps you describe also work for iGPU passthru. I do the same on my N100 based mini-PCs for trans-coding. Possibly add a note to the examples doc that mentions this applies to both dGPU and iGPU but leave the rest the same for your dGPU example.
