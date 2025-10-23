From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 17:00:28 +0000
Message-ID: <454837.rc2456090606@nixpkgs.nixlore.dev>
In-Reply-To: <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev> <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#discussion_r2456090606
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -58,8 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ruby
>      tcl
>      perl
> -    python3
> -  ];
> +  ]
> +  ++ optional enablePython python3;

Using the Nixpkgs toolchain would presumably fix this.
