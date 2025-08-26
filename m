From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-desktop,trilium-server: 0.97.2 -> 0.98.0 | refactor
Date: Tue, 26 Aug 2025 02:39:59 +0000
Message-ID: <434791.rc2299589149@nixpkgs.nixlore.dev>
In-Reply-To: <434791.rc2299558549@nixpkgs.nixlore.dev>
References: <434791@nixpkgs.nixlore.dev> <434791.rc2299558549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434791#discussion_r2299589149
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
> @@ -14,8 +14,8 @@
> [...]
>  
>  let
> -  pname = "trilium-next-desktop";
> -  version = "0.97.2";
> +  pname = "trilium-desktop";
> +  version = "0.98.0";
>  
>    triliumSource = os: arch: sha256: {

I hope i did it right. i updated sha265 references to hash in the desktop package, the server package and the update script
