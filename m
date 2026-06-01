From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unify ldacbt and libldac-dec
Date: Mon, 01 Jun 2026 07:22:50 +0000
Message-ID: <514052.rc3332300938@nixpkgs.nixlore.dev>
In-Reply-To: <514052.rc3332294942@nixpkgs.nixlore.dev>
References: <514052@nixpkgs.nixlore.dev> <514052.rc3332294942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514052#discussion_r3332300938
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
> @@ -52,6 +52,7 @@
>    fdk_aac,
>    libopus,
>    ldacbt,
> +  ldacBtDecodeSupport ? true,

there might be some other reason to disable ldac decoding? idk. i am not against removing it.
