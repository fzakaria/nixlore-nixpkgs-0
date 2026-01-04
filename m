From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: fix update scripts
Date: Sun, 04 Jan 2026 09:52:29 +0000
Message-ID: <464656.rc2659545427@nixpkgs.nixlore.dev>
In-Reply-To: <464656.patch.83e57c40492f@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev> <464656.patch.83e57c40492f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656#discussion_r2659545427
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stp/package.nix b/pkgs/by-name/st/stp/package.nix
> @@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
>      updateScript = nix-update-script {
>        extraArgs = [
>          "--version-regex"
> -        "^v(2\\.3\\.[0-9]+)$"
> +        "^(2\\.3\\.[0-9]+)$"

Seems correct to me: https://github.com/stp/stp/tags
