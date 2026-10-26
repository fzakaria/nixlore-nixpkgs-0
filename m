From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Mon, 26 Oct 2026 01:05:33 +0000
Message-ID: <456982.rc4373223300@nixpkgs.nixlore.dev>
In-Reply-To: <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4373223300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "NTFS/FAT parser for digital forensics & incident response";
> +    # vsc_mount requires llfuse, which has been removed from nixpkgs as it
> +    # depends on the unmaintained fuse2. Shadow copy mounting is unavailable.
> +    homepage = "https://github.com/msuhanov/dfir_ntfs";
> +    changelog = "https://github.com/msuhanov/dfir_ntfs/blob/${version}/ChangeLog";
> +    license = lib.licenses.gpl3;

gpl3Plus or gpl3Only?
