From: "s0ssh" <s0ssh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-workstation: vmware-mount segfaults right away
Date: Fri, 30 Jan 2026 16:36:10 +0000
Message-ID: <433159.c3824635533@nixpkgs.nixlore.dev>
In-Reply-To: <433159@nixpkgs.nixlore.dev>
References: <433159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433159#issuecomment-3824635533
X-GitHub-Login: s0ssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution to this can be found on the NixOS wiki: https://nixos.wiki/wiki/Virtualization

> ## NixOS as a VM host
> 
> This section covers if you want to run virtual machines from within Nix(OS).
> ### VMware
>
> 1. In your configuration.nix add the following line `virtualisation.vmware.host.enable = true;`
> 2. reboot

I have tested the package both with and without this line present in the config, and can attest that it segfaults without the line but functions as intended with it.
