From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: 4.0.0 -> 4.1.0
Date: Sun, 10 May 2026 23:09:06 +0000
Message-ID: <518216.rc3215672388@nixpkgs.nixlore.dev>
In-Reply-To: <518216.patch.20fa2df902ec@nixpkgs.nixlore.dev>
References: <518216@nixpkgs.nixlore.dev> <518216.patch.20fa2df902ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518216#discussion_r3215672388
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zf/zfs-replicate/package.nix b/pkgs/by-name/zf/zfs-replicate/package.nix
> @@ -8,14 +8,15 @@
> [...]
> +  __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "alunduil";
>      repo = "zfs-replicate";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-VajMSoFZ4SQXpuF1Lo6S9IhxvspCfUwpNw5zg16uA3M=";
> +    hash = "sha256-eu325le5TklwiLLktYy5BwR5U5iJYFiNIPHJk2CUo54=";

error: hash mismatch in fixed-output derivation '/nix/store/nys5kzag6il0kgvk1kgnigwszzfqvzcs-source.drv':
         specified: sha256-eu325le5TklwiLLktYy5BwR5U5iJYFiNIPHJk2CUo54=
            got:    sha256-7UoFx2XtadsQqavR5BTwbylaDksWSRxy5o+2hCOzfBw=
