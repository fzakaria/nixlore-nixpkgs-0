From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-config-inspect: init at 0-unstable-2025-08-28
Date: Sun, 23 Nov 2025 19:31:09 +0000
Message-ID: <464352.rc2554277218@nixpkgs.nixlore.dev>
In-Reply-To: <464352.patch.9e9d21de59d2@nixpkgs.nixlore.dev>
References: <464352@nixpkgs.nixlore.dev> <464352.patch.9e9d21de59d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464352#discussion_r2554277218
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-config-inspect/package.nix b/pkgs/by-name/te/terraform-config-inspect/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-3zl2rGij/DBwFOKCLQIkadgKhHYOA+e7v5qrU2qbd+g=";
> +  };
> +
> +  vendorHash = "sha256-iYrSk9JqxvhYSJuSv/nhZep41gRr644ZzGFWXMGQgyc=";
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  meta = {

```suggestion
  meta = {
    mainProgram = "terraform-config-inspect";
```
