From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nvidia-gpu-exporter: 1.15.1 -> 2.0.0
Date: Sat, 05 Dec 2026 00:12:01 +0000
Message-ID: <579500.c7427981541@nixpkgs.nixlore.dev>
In-Reply-To: <579500@nixpkgs.nixlore.dev>
References: <579500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579500#issuecomment-7427981541
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `nvidia_gpu_exporter` v2, the default backend is now `nvml` ([ref](https://github.com/utkuozdemir/nvidia_gpu_exporter/releases/tag/v2.0.0)). In that case, shouldn't [the default backend in the NixOS module](https://github.com/NixOS/nixpkgs/blob/26.11/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix#L40) also be changed to `nvml`?
