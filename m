From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-edges: init at 0.11.1
Date: Wed, 17 Dec 2025 20:17:29 +0000
Message-ID: <471705.rc2628505667@nixpkgs.nixlore.dev>
In-Reply-To: <471705.patch.06de57de0481@nixpkgs.nixlore.dev>
References: <471705@nixpkgs.nixlore.dev> <471705.patch.06de57de0481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471705#discussion_r2628505667
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/way-edges/package.nix b/pkgs/by-name/wa/way-edges/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    libpulseaudio
> +  ];
> +
> +  RUSTFLAGS = [
> +    "--cfg tokio_unstable"
> +    "--cfg tokio_uring"
> +  ];
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
