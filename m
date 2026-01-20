From: "mateowoetam" <mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rpp-opencl: is broken, fails to build.
Date: Tue, 20 Jan 2026 03:08:18 +0000
Message-ID: <481463.c3770819520@nixpkgs.nixlore.dev>
In-Reply-To: <481463@nixpkgs.nixlore.dev>
References: <481463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481463#issuecomment-3770819520
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `rpp-hip` isn't marked broken and you could use it.
> 
> Why are you trying to add rpp to `hardware.graphics.extraPackages`? I'd be surprised to see anything looking for it in /run/opengl-driver.

I'm trying to run [C2ME](https://modrinth.com/mod/c2me-fabric)'s unreleased alpha that they publish on [their Discord](https://discord.relativitymc.org/) that has hardware acceleration support. I've been told I needed the ROCm opencl packages. Which makes sense since I have a 7900XT.

When I put the mod into the mod folder and try to start the server it just stops immediately.
