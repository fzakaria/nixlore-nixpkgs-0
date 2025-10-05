From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hygg: init at 0.1.19
Date: Sun, 05 Oct 2025 18:08:36 +0000
Message-ID: <448907.rc2404598798@nixpkgs.nixlore.dev>
In-Reply-To: <448907.rc2404595869@nixpkgs.nixlore.dev>
References: <448907@nixpkgs.nixlore.dev> <448907.rc2404595869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448907#discussion_r2404598798
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hygg/package.nix b/pkgs/by-name/hy/hygg/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Minimalistic Vim-like TUI document reader.";
> +    homepage = "https://terminaltrove.com/hygg";

something like this 
```nix
    longDescription = ''
      Hygg provides universal document support for PDF,EPUB DOCX amongst others
      It also comes with:
      * keyboard based navigation - Vim-inspired keybindings
      * Powerful search - Find anything instantly, highlight important passages, add bookmarks
      * Never lose your place - Automatic progress saving
      * Extensible workflows - Execute commands directly from copied text
      * Respects your privacy - Run locally without server, or selfhost the sync server
    '';
```
