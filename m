From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-facter-modules: NVIDIA driver incorrectly added to initrd modules, causing build failure
Date: Mon, 30 Mar 2026 19:33:54 +0000
Message-ID: <485579.c4157637715@nixpkgs.nixlore.dev>
In-Reply-To: <485579@nixpkgs.nixlore.dev>
References: <485579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485579#issuecomment-4157637715
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hardware.facter.detected.boot.graphics.kernelModules = lib.mkForce ["amdgpu"]; # my iGPU

@sjcobb2022, nice; however, the point is to have nvidia in initrd. We should still investigate the issue, and fix so we can load nvidia into initrd
