From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: 2.1.0 -> 2.6.0
Date: Sun, 08 Mar 2026 00:23:51 +0000
Message-ID: <497742.rc2900872349@nixpkgs.nixlore.dev>
In-Reply-To: <497742.patch.0a381a939eee@nixpkgs.nixlore.dev>
References: <497742@nixpkgs.nixlore.dev> <497742.patch.0a381a939eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497742#discussion_r2900872349
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
> @@ -127,7 +127,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      homepage = "https://multiviewer.app";
>      downloadPage = "https://multiviewer.app/download";
>      license = lib.licenses.unfree;
> -    maintainers = with lib.maintainers; [ babeuh ];
> +    maintainers = with lib.maintainers; [ babeuh philipp-tty];

Minor formatting: the maintainers list is missing a space before the closing bracket (`[ babeuh philipp-tty];`). This file already uses spaced list formatting elsewhere (e.g., `platforms = [ "x86_64-linux" ];`), so please make this consistent.
```suggestion
    maintainers = with lib.maintainers; [ babeuh philipp-tty ];
```
