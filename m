From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.11.2
Date: Fri, 01 Aug 2025 13:19:55 +0000
Message-ID: <430097.rc2247977244@nixpkgs.nixlore.dev>
In-Reply-To: <430097.patch.3d90c7599709@nixpkgs.nixlore.dev>
References: <430097@nixpkgs.nixlore.dev> <430097.patch.3d90c7599709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430097#discussion_r2247977244
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # Match goreleaser env: CGO_ENABLED=0
> +  env.CGO_ENABLED = 0;
> +
> +  # Rename binary to match goreleaser config: binary: inngest
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/inngest
> +  '';
> +

generate completion like

https://github.com/NixOS/nixpkgs/blob/3b19834ec6e63f44a63e12528b72577266f28a70/pkgs/by-name/fh/fh/package.nix#L39-L44
