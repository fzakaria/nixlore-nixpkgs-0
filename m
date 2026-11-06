From: "alsy4" <alsy4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Fri, 06 Nov 2026 06:17:03 +0000
Message-ID: <578970.c6678508034@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6678508034
X-GitHub-Login: alsy4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using **Obsidian 1.14.5** on the unstable channel

With curent config: 
Intel iGPU with Intel Processor and nvidia dGPU.
Hyprland + GNOME 50

I found these errors are shown when running the app:

`
MESA-LOADER: failed to open nvidia-drm: /run/opengl-driver/lib/gbm/nvidia-drm_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
MESA-LOADER: failed to open nvidia-drm: /run/opengl-driver/lib/gbm/nvidia-drm_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
`

along with the errors shown in the log output.

And, clearing the cache with `rm -rf "$HOME/.config/obsidian/"{Cache,"Code Cache",GPUCache` also works for me.
