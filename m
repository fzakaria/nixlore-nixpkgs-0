From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisbpf: init at 0.10.0-unstable-2026-08-12
Date: Sat, 15 Aug 2026 06:45:55 +0000
Message-ID: <551808.rc3788761322@nixpkgs.nixlore.dev>
In-Reply-To: <551808.patch.72533fe80355@nixpkgs.nixlore.dev>
References: <551808@nixpkgs.nixlore.dev> <551808.patch.72533fe80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551808#discussion_r3788761322
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisbpf/package.nix b/pkgs/by-name/ae/aegisbpf/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  meta = {
> +    description = "BPF-LSM runtime security agent with race-free in-kernel enforcement";
> +    homepage = "https://github.com/ErenAri/Aegis-BPF";
> +    changelog = "https://github.com/ErenAri/Aegis-BPF/blob/${finalAttrs.src.rev}/docs/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ erenari ];
> +    mainProgram = "aegisbpf";
> +    # vmlinux header + tested toolchain are x86_64 for this initial packaging.

```suggestion

```
This isn't a comment that will be relevant to future maintainers. (If you want a comment about it it should be in the form of a FIXME.)
