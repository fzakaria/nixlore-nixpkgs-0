From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Tue, 09 Dec 2025 12:40:17 +0000
Message-ID: <450675.rc2602476022@nixpkgs.nixlore.dev>
In-Reply-To: <450675.rc2589028394@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev> <450675.rc2589028394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#discussion_r2602476022
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
> @@ -1,7 +1,153 @@
> [...]
> +  meta = {
> +    description = "Sample UEFI firmware for Cloud Hypervisor and KVM";
> +    homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
> +    license = lib.licenses.bsd2;
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];

Actually, If I understood meta.broken correctly, aarch64 is working. This is what the change was initially for.
