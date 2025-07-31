From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] force-riscv: init at 0.9.0-unstable-2023-10-17
Date: Thu, 31 Jul 2025 02:41:31 +0000
Message-ID: <429179.rc2244224724@nixpkgs.nixlore.dev>
In-Reply-To: <429179.patch.019ecdc6a845@nixpkgs.nixlore.dev>
References: <429179@nixpkgs.nixlore.dev> <429179.patch.019ecdc6a845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429179#discussion_r2244224724
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/force-riscv/package.nix b/pkgs/by-name/fo/force-riscv/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +      cp -r 3rd_party/py/ $out/3rd_party/
> +      cp -r config/ utils/ $out/
> +      cp -r riscv/arch_data/ $out/riscv/
> +    '';
> +
> +  meta = {
> +    description = "FORCE-RISCV is an instruction sequence generator (ISG) for the RISC-V instruction set architecture";

```suggestion
    description = "Instruction sequence generator (ISG) for the RISC-V instruction set architecture";
```
