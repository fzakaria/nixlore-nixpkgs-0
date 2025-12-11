From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifitui: init at 0.8.0
Date: Thu, 11 Dec 2025 16:52:00 +0000
Message-ID: <469923.rc2611338979@nixpkgs.nixlore.dev>
In-Reply-To: <469923.patch.b7bd3d82d118@nixpkgs.nixlore.dev>
References: <469923@nixpkgs.nixlore.dev> <469923.patch.b7bd3d82d118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469923#discussion_r2611338979
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifitui/package.nix b/pkgs/by-name/wi/wifitui/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-JFs+7MDc0/hIDrefSRLWXurwJvvpR7LHJmCvmO1lpHA=";
> +  };
> +
> +  vendorHash = "sha256-SEQPc13cefzT8SyuD3UmNtTDgcrXUGTX54SBrnOHJJw=";
> +
> +  ldflags = [
> +    "-X main.Version=${version}"
> +  ];

It's also pretty common to use `-s` and `-w`, but it's up to you if you want those flags.
