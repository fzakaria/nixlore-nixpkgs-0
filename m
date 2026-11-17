From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Tue, 17 Nov 2026 09:12:06 +0000
Message-ID: <456982.rc4597475315@nixpkgs.nixlore.dev>
In-Reply-To: <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4597475315
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "NTFS/FAT parser for digital forensics & incident response";
> +    # vsc_mount requires llfuse, which has been removed from nixpkgs as it
> +    # depends on the unmaintained fuse2. Shadow copy mounting is unavailable.
> +    homepage = "https://github.com/msuhanov/dfir_ntfs";

Why is this comment relevant, and is it relevant specifically to the homepage? I doubt so. Also, I don't understand what does it mean really.
