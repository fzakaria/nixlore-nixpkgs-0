From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: add rocm support for machine-learning
Date: Mon, 02 Feb 2026 20:28:29 +0000
Message-ID: <484093.c3837344462@nixpkgs.nixlore.dev>
In-Reply-To: <484093@nixpkgs.nixlore.dev>
References: <484093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484093#issuecomment-3837344462
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it doesn't work on my server either, it doesn't seem to utilize my rx 7600 gpu.
Might be gpu specific though, I've done some research on it and I think rx 7600 isn't officially supported by rocm.
I've tried some hacks and such, no result.

Some related links:
https://github.com/ROCm/ROCm/issues/2901
https://discourse.nixos.org/t/testing-gpu-compute-on-amd-apu-nixos/47060
https://github.com/ROCm/ROCm/issues/2627
https://github.com/ROCm/ROCm/issues/4210
https://github.com/ROCm/TheRock/blob/main/ROADMAP.md
https://rocm.docs.amd.com/projects/install-on-linux/en/latest/reference/system-requirements.html
https://docs.ollama.com/gpu#overrides-on-linux
