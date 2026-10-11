From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperhdr: 21.0.0.0 -> 22.0.0.0
Date: Sun, 11 Oct 2026 09:08:32 +0000
Message-ID: <572369.rc4240999496@nixpkgs.nixlore.dev>
In-Reply-To: <572369.rc4238686618@nixpkgs.nixlore.dev>
References: <572369@nixpkgs.nixlore.dev> <572369.rc4238686618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572369#discussion_r4240999496
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -66,9 +69,14 @@ stdenv.mkDerivation (finalAttrs: {
>      (cmakeBool "USE_SYSTEM_STB_LIBS" true)
>    ];
>  
> +  postFixup = ''
> +    addDriverRunpath $out/bin/.hyperhdr-wrapped $out/lib/hyperhdr/libsmart-pipewire.so
> +  '';
> +

LGTM thanks
