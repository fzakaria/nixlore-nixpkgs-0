From: "vadim-su" <vadim-su@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mojo: init at 1.0.0b2.dev2026052421
Date: Mon, 25 May 2026 02:32:19 +0000
Message-ID: <523845.rc3295805104@nixpkgs.nixlore.dev>
In-Reply-To: <523845.patch.1e3a0ccb0fb7@nixpkgs.nixlore.dev>
References: <523845@nixpkgs.nixlore.dev> <523845.patch.1e3a0ccb0fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523845#discussion_r3295805104
X-GitHub-Login: vadim-su
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo/package.nix b/pkgs/by-name/mo/mojo/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +    pythonEnv
> +  ];
> +
> +  ncursesCompat = ncurses.override {
> +    abiVersion = "6";
> +    unicodeSupport = false;
> +    withTermlib = true;
> +  };

I'm not sure about this part, but I don't know how to do this better
