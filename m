From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpflinter: init at v0.1.5
Date: Sat, 27 Dec 2025 17:51:30 +0000
Message-ID: <474393.rc2649251413@nixpkgs.nixlore.dev>
In-Reply-To: <474393.patch.9cd450cb98c5@nixpkgs.nixlore.dev>
References: <474393@nixpkgs.nixlore.dev> <474393.patch.9cd450cb98c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474393#discussion_r2649251413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpflinter/package.nix b/pkgs/by-name/bp/bpflinter/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    })
> +  ];
> +
> +  cargoHash = "sha256-OChF679ZzbzgM6gj4PInQxk/hQi4dxYxHYGLlKwh2Ko=";
> +
> +  meta = {
> +    mainProgram = "bpflinter";
> +    description = "Linting functionality for BPF C programs.";

```suggestion
    description = "Linting functionality for BPF C programs";
```
