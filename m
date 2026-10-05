From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ebpf-headers: init
Date: Mon, 05 Oct 2026 09:31:15 +0000
Message-ID: <569786.rc4182537911@nixpkgs.nixlore.dev>
In-Reply-To: <569786.rc4179568096@nixpkgs.nixlore.dev>
References: <569786@nixpkgs.nixlore.dev> <569786.rc4179568096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569786#discussion_r4182537911
X-GitHub-Login: RaitoBezarius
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

This is done.
