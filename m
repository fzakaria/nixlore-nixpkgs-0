From: "StrawbDevEmma" <StrawbDevEmma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: black screen/no output when started from display manager
Date: Tue, 12 May 2026 20:17:36 +0000
Message-ID: <518280.c4434429147@nixpkgs.nixlore.dev>
In-Reply-To: <518280@nixpkgs.nixlore.dev>
References: <518280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518280#issuecomment-4434429147
X-GitHub-Login: StrawbDevEmma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm. i tried running a stripped down version of that config as a vm which worked flawlessly., though that was against current nixpkgs-unstable. Which probably invokes a different opengl path, but my main machine also runs a amdgpu so that should be the same. so no idea what exactly is going on there
> 
> (thanks github for not letting me upload a .nix file)
> 
> [config.nix.txt](https://github.com/user-attachments/files/27583451/config.nix.txt)

its gotta be something specific to amdgpu and mesa then? maybe something also specific to my config since niri is working on your amdgpu rig? but i assume it didnt happen in the vm bc its using virtio-vga-gl for graphics instead of amdgpu? strange at the very least tho.. im not sure what else to try in order to figure this out ngl.
