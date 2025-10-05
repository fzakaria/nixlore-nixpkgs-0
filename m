From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hygg: init at 0.1.19
Date: Sun, 05 Oct 2025 18:00:03 +0000
Message-ID: <448907.rc2404595468@nixpkgs.nixlore.dev>
In-Reply-To: <448907.patch.dad647d69908@nixpkgs.nixlore.dev>
References: <448907@nixpkgs.nixlore.dev> <448907.patch.dad647d69908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448907#discussion_r2404595468
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hygg/package.nix b/pkgs/by-name/hy/hygg/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Minimalistic Vim-like TUI document reader.";

Sorry i just spotted that dot
```suggestion
    description = "Minimalistic Vim-like TUI document reader";
```
