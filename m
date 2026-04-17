From: "OFFTKP" <OFFTKP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] felix86: init at 26.04
Date: Fri, 17 Apr 2026 16:06:24 +0000
Message-ID: <499514.c4269546379@nixpkgs.nixlore.dev>
In-Reply-To: <499514@nixpkgs.nixlore.dev>
References: <499514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499514#issuecomment-4269546379
X-GitHub-Login: OFFTKP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @eljamm Okay, I think I fixed the problem. The updated rootfs repo should build the image correctly using the BuildAll script, just comment out the ones you don't need.
> 
> That works perfectly, thanks!
> 
> > Anyway, this brings a question in mind. If Nix wants to have reproducible packages, how do we tackle the fact that apt may remove or update packages when building the rootfs?
> 
> To have a truly reproducible rootfs, we must also generate it using Nix, which would guarantee that packages stay the same as long as we're on the same Nixpkgs version.
> 
> As a stopgap measure, I've started attempting to use [Nix dockerTools](https://nix.dev/tutorials/nixos/building-and-running-docker-images.html) to build the rootfs and I've had some success with that, but it's still a WIP. There may also be a way to do this purely with Nix (without docker), which I'll look into.

Sounds great, thanks for your work
