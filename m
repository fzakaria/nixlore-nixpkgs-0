From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.7.2 -> 1.8.2
Date: Sun, 28 Jun 2026 16:30:18 +0000
Message-ID: <536304.rc3488185168@nixpkgs.nixlore.dev>
In-Reply-To: <536304.patch.30080ce0ec68@nixpkgs.nixlore.dev>
References: <536304@nixpkgs.nixlore.dev> <536304.patch.30080ce0ec68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536304#discussion_r3488185168
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -324,6 +324,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      changelog = "https://github.com/zed-industries/zed/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [
> +      damidoug

This should be a separate commit
