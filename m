From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ebpf-headers: init
Date: Sun, 04 Oct 2026 22:17:22 +0000
Message-ID: <569786.rc4179568096@nixpkgs.nixlore.dev>
In-Reply-To: <569786.patch.2d750e59d690@nixpkgs.nixlore.dev>
References: <569786@nixpkgs.nixlore.dev> <569786.patch.2d750e59d690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569786#discussion_r4179568096
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/ebpf-headers.nix b/pkgs/os-specific/linux/kernel/ebpf-headers.nix
> @@ -0,0 +1,28 @@
> [...]
> +    };
> +
> +    meta = {
> +      description = "vmlinux.h (kernel BTF) for BPF programs, from Linux ${kernel.version}";
> +      homepage = "https://docs.kernel.org/bpf/btf.html";
> +      license = lib.licenses.gpl2Only;
> +      platforms = lib.platforms.linux;
> +    };

I'd like to not have this without maintainer, imho `teams.linux-kernel` should be fine though.
cc @NixOS/linux-kernel .
