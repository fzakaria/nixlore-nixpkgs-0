From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unify ldacbt and libldac-dec
Date: Mon, 01 Jun 2026 07:24:07 +0000
Message-ID: <514052.rc3332308736@nixpkgs.nixlore.dev>
In-Reply-To: <514052.rc3332294942@nixpkgs.nixlore.dev>
References: <514052@nixpkgs.nixlore.dev> <514052.rc3332294942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514052#discussion_r3332308736
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
> @@ -52,6 +52,7 @@
>    fdk_aac,
>    libopus,
>    ldacbt,
> +  ldacBtDecodeSupport ? true,

I think we can always readd it if it becomes a problem.
