From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Mon, 06 Apr 2026 08:53:12 +0000
Message-ID: <503451.rc3038660129@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc3038107817@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc3038107817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3038660129
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    libxcursor
> +    libx11
> +    libxtst
> +    libxkbcommon
> +    libudev-zero
> +    pango
> +    pipewire
> +    (lib.getLib stdenv.cc.cc)

can't confirm nor deny, i don't know how that part works
