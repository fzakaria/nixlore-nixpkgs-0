From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit: CDI generator may run before NVIDIA driver is loaded
Date: Sat, 18 Oct 2025 12:06:20 +0000
Message-ID: <451912.c3418360324@nixpkgs.nixlore.dev>
In-Reply-To: <451912@nixpkgs.nixlore.dev>
References: <451912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451912#issuecomment-3418360324
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just realized I hadn’t shared an important detail earlier. In my case, the NVIDIA GPU is an eGPU. The issue only happens when I hot-plug it AFTER the system has already started, which makes sense. When I boot the system with the eGPU already connected, everything works fine.

Oh wow, thank you @taha-yassine. This is a **very** important clarification :)

I don't have such a setup, so I don't really know to what triggers look for in order to make them trigger a CDI spec regeneration.

Can you share with me what are the steps or how do you boot that system, how you add eGPU's, register them...? It would help a lot to understand where we can plug in our logic.
