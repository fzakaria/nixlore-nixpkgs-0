From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Mon, 01 Jun 2026 07:34:33 +0000
Message-ID: <447173.rc3332368800@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3331202360@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3331202360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3332368800
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -50,64 +57,231 @@ class BootSpec:
> [...]
> +            tmp.close()
> +            os.rename(tmp.name, path)
> +
>  
>  class SystemIdentifier(NamedTuple):
>      profile: str | None
>      generation: int
>      specialisation: str | None

We still use it as the type returned from `get_generations`.
