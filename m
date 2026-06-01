From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: patched Discord Canary NVENC screenshare regresses after NVIDIA kernel-modules refactor
Date: Mon, 01 Jun 2026 18:21:02 +0000
Message-ID: <523958.c4595322589@nixpkgs.nixlore.dev>
In-Reply-To: <523958@nixpkgs.nixlore.dev>
References: <523958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523958#issuecomment-4595322589
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LAlto96 @Kiskae I am having very similar issues after upgrading to nixos 26.05.. I have a NVidia GTX 980, and basically when it boots I receive warnings "GTX 980 GPU installed in this system is supported by NVIDIA 580.xx Legacy drivers. Please visit http://www.nvidia.com/object/unix.html for more information. The 595.71.05 NVIDIA driver will ignore"

I am having all sorts of problems with NVENC for video players, also my monitor does not come up anymore after suspending.

I had to disable hardware acceleration on Jellyfin for example because NVidia NVENC was completely broken. After I disabled, videos stopped having "Playback failed due to a fatal player error".

Actually Nvidia driver is completely broken for me:

```sh 
nvidia-smi
NVIDIA-SMI has failed because it couldn't communicate with the NVIDIA driver. Make sure that the latest NVIDIA driver is installed and running.
```
