From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdtop: init at 0.2.6
Date: Tue, 28 Jul 2026 13:31:14 +0000
Message-ID: <546578.rc3665910295@nixpkgs.nixlore.dev>
In-Reply-To: <546578.patch.94dc12712e7e@nixpkgs.nixlore.dev>
References: <546578@nixpkgs.nixlore.dev> <546578.patch.94dc12712e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546578#discussion_r3665910295
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amdtop/package.nix b/pkgs/by-name/am/amdtop/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Nvitop-style TUI frontend for amdgpu_top (AMDGPU + Strix Halo XDNA NPU";
> +    homepage = "https://github.com/lhl/amdtop";
> +    changelog = "https://github.com/lhl/amdtop/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/lhl/amdtop/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
