From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Fri, 23 Jan 2026 15:11:26 +0000
Message-ID: <479132.rc2721617221@nixpkgs.nixlore.dev>
In-Reply-To: <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.patch.b962807d0c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2721617221
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    patchShebangs packages/desktop/node_modules
> +
> +    mkdir -p packages/desktop/src-tauri/sidecars
> +    cp ${opencode}/bin/opencode packages/desktop/src-tauri/sidecars/opencode-cli-${stdenv.hostPlatform.rust.rustcTarget}
> +  '';
> +
> +  meta = with lib; {
> +    description = "OpenCode Desktop App";

See https://nixos.org/manual/nixpkgs/stable/#var-meta-description

Something like (from Homebrew)

```suggestion
    description = "AI coding agent desktop client";
```
