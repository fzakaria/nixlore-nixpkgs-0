From: "damidoug" <damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.7.2 -> 1.8.2
Date: Sun, 28 Jun 2026 18:54:54 +0000
Message-ID: <536304.rc3488375939@nixpkgs.nixlore.dev>
In-Reply-To: <536304.rc3488185168@nixpkgs.nixlore.dev>
References: <536304@nixpkgs.nixlore.dev> <536304.rc3488185168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536304#discussion_r3488375939
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -324,6 +324,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      changelog = "https://github.com/zed-industries/zed/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [
> +      damidoug

Why? if i'm updating i can add it in the same commit to be simple.
