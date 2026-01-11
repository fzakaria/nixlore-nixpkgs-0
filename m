From: "5310" <5310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: add HIP RT support; improve HIP support; rocmPackages.hiprt: fix wrong lib paths
Date: Sun, 11 Jan 2026 07:53:58 +0000
Message-ID: <441511.c3734203313@nixpkgs.nixlore.dev>
In-Reply-To: <441511@nixpkgs.nixlore.dev>
References: <441511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441511#issuecomment-3734203313
X-GitHub-Login: 5310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pardon the ping. Do I have to enable anything on top of the following to get HIP RT support in Blender?

I am currently running Blender with [`rocmSupport`](https://github.com/NixOS/nixpkgs/pull/463064) through the newly enabled config flag. HIP is working as expected on my Radeon 9060XT. But the HIP RT checkbox is still greyed out. 

I have the following in `configuration.nix`:
```
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.amdgpu = {
    opencl.enable = true;
  };
```

Do I have still have to configure anything else?
