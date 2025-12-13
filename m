From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: other than ubuntu container, all other containers will fail to start when told to utilise nvidia-container-toolkit, and nvidia prime offload does not work in "working" ubuntu container distrobox
Date: Sat, 13 Dec 2025 08:36:07 +0000
Message-ID: <470157.c3649116835@nixpkgs.nixlore.dev>
In-Reply-To: <470157@nixpkgs.nixlore.dev>
References: <470157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470157#issuecomment-3649116835
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I now understand that only the nvidia executables in the container toolkit specifically are included, but my main issue would be that it seems I can't create distroboxes other than ones using the ubuntu image specifically (which unfortunately by coincidence seems to be the image most used for testing these distrobox issues here) when telling them to use the nvidia container toolkit, and the fact that offloading gpu workloads onto my nvidia dGPU on my laptop doesn't seem to be working, even with the `__NV_PRIME_RENDER_OFFLOAD=1` __GLX_VENDOR_LIBRARY_NAME=nvidia` added before, instead of prime-offload or nvidia-offload or the distro-specific version of the command.
