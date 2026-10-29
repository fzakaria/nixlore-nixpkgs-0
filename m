From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvx: init at 0-unstable-2026-10-04
Date: Thu, 29 Oct 2026 21:50:27 +0000
Message-ID: <570409.rc4418277424@nixpkgs.nixlore.dev>
In-Reply-To: <570409.rc4416417016@nixpkgs.nixlore.dev>
References: <570409@nixpkgs.nixlore.dev> <570409.rc4416417016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570409#discussion_r4418277424
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvx/package.nix b/pkgs/by-name/nv/nvx/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    longDescription = ''
> +      NVX creates hardware-enforced, isolated micro-VM sandboxes for agentic
> +      workloads. It orchestrates OpenVMM to run untrusted code inside a
> +      lightweight virtual machine with KVM or MSHV as the hypervisor backend.
> +    '';
> +    homepage = "https://github.com/microsoft/nvx";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Thanks for the correcting me on the missing maintainers. Fixed now.
