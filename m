From: "BronzeDeer" <BronzeDeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-completion-sync: add updateScript
Date: Sat, 02 May 2026 08:38:15 +0000
Message-ID: <515525.rc3176397665@nixpkgs.nixlore.dev>
In-Reply-To: <515525.rc3174561282@nixpkgs.nixlore.dev>
References: <515525@nixpkgs.nixlore.dev> <515525.rc3174561282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515525#discussion_r3176397665
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-completion-sync/package.nix b/pkgs/by-name/zs/zsh-completion-sync/package.nix
> @@ -23,6 +24,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      install -D zsh-completion-sync.plugin.zsh  $out/share/zsh-completion-sync/zsh-completion-sync.plugin.zsh
>    '';
>  
> +  passthru.updateScript = gitUpdater {

I'll do that first and then let if r-ryantm do the actual version update
