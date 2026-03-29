From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: 0-unstable-2023-06-06 -> 0-unstable-2026-03-24, unbreak
Date: Sun, 29 Mar 2026 00:35:41 +0000
Message-ID: <504226.rc3005529010@nixpkgs.nixlore.dev>
In-Reply-To: <504226.patch.7272b6ad4d63@nixpkgs.nixlore.dev>
References: <504226@nixpkgs.nixlore.dev> <504226.patch.7272b6ad4d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504226#discussion_r3005529010
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix
> @@ -48,19 +67,19 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = {
>      homepage = "https://github.com/canokeys/canokey-qemu";
> -    description = "CanoKey QEMU Virt Card";
> +    description = "CanoKey QEMU Virtual Card";
> +    longDescription = "A virtual OPENPGP and FIDO2 card. Only for testing purpose. There is no warranty on security.";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ oxalica ];

Would you mind adding yourself as a maintainer and removing me from the list? There are quite some changes in this PR.
