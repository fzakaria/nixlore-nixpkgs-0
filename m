From: "Xdavius" <Xdavius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: faugus-launcher: Cannot run /sbin/ldconfig
Date: Sun, 15 Mar 2026 22:18:07 +0000
Message-ID: <485863.c4064023430@nixpkgs.nixlore.dev>
In-Reply-To: <485863@nixpkgs.nixlore.dev>
References: <485863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485863#issuecomment-4064023430
X-GitHub-Login: Xdavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd recommend creating a new issue for this. Likely it's related to the nixpkgs UMU version since I think lutris and faugus-launcher uses that component I think.

Hi.

I'm not sure it's umu issue...
As faugus launcher, Lutris work the same way :
They both download their own umu and proton. 
In all distros, they are only dependent on Vulkan (and lib32 vulkan), python and other stuff like gamemode and mangohud.

For me the issue is Faugus-launcher nixpkg. I'm not able to use the proton and umu downloaded by Faugus-launcher (and same with Lutris).

Was working before and it doesn't work anymore.
My team is GLF, who made GLF-OS gaming-distro, on top of Nix using Flakes.

The way is :
Is it a nix package issue ? Or GLF issue I mean, our conf in flakes...

I'm still searching. 
If you want you can have a look on our conf :

https://framagit.org/gaming-linux-fr/glf-os/glf-os

Maybe we made something wrong...
