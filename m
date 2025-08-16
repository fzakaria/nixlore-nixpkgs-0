From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sinkzone: init at 0.1.0
Date: Sat, 16 Aug 2025 06:54:48 +0000
Message-ID: <434155.rc2280281130@nixpkgs.nixlore.dev>
In-Reply-To: <434155.rc2280280516@nixpkgs.nixlore.dev>
References: <434155@nixpkgs.nixlore.dev> <434155.rc2280280516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434155#discussion_r2280281130
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sinkzone/package.nix b/pkgs/by-name/si/sinkzone/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 docs/${finalAttrs.meta.mainProgram}.1 -t $out/share/man/man1

The man page name is supposed to be the same as the program name.
