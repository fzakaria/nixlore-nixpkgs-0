From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Tue, 03 Nov 2026 16:29:39 +0000
Message-ID: <538226.rc4457537906@nixpkgs.nixlore.dev>
In-Reply-To: <538226.rc3795866446@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev> <538226.rc3795866446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#discussion_r4457537906
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    ninja
> +    pkg-config
> +    bun
> +    nodejs
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "DISTRO_NIX" true)

Is this still needed? @ejalxndr @DrymarchonShaun
