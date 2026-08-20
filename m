From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vm-curator: init at 1.4.0
Date: Thu, 20 Aug 2026 12:15:33 +0000
Message-ID: <554657.rc3821450392@nixpkgs.nixlore.dev>
In-Reply-To: <554657.patch.3bf7739b00c9@nixpkgs.nixlore.dev>
References: <554657@nixpkgs.nixlore.dev> <554657.patch.3bf7739b00c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554657#discussion_r3821450392
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vm-curator/package.nix b/pkgs/by-name/vm/vm-curator/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-W0UsPEsUQfAfnQ6rkgBX1L23Fr2iPQ1Z7la9yzKl1ZA=";
> +  };
> +
> +  cargoHash = "sha256-Z3jT9nz4ezGI36dZla+43NVTS7KP2Yzgk9McukVsLtg=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ udev ];

add versionCheckHook
