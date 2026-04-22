From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: enable amd-pstate for amd cpus
Date: Wed, 22 Apr 2026 14:53:06 +0000
Message-ID: <512275.c4297292232@nixpkgs.nixlore.dev>
In-Reply-To: <512275@nixpkgs.nixlore.dev>
References: <512275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512275#issuecomment-4297292232
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we had the same thought https://github.com/NixOS/nixpkgs/pull/512393 :laughing: 

I added a specific `hardware.cpu.amd` module for `amd_pstate` in my PR, which I think might be worth considering, so anyone not using facter can enable it as well, but this is just a suggestion so feel free to ignore me.
