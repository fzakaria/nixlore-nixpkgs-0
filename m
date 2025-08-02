From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-viewer: Update metadata
Date: Sat, 02 Aug 2025 14:08:53 +0000
Message-ID: <430366.rc2249259928@nixpkgs.nixlore.dev>
In-Reply-To: <430366.patch.0a877d70adef@nixpkgs.nixlore.dev>
References: <430366@nixpkgs.nixlore.dev> <430366.patch.0a877d70adef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430366#discussion_r2249259928
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virt-viewer/package.nix b/pkgs/by-name/vi/virt-viewer/package.nix
> @@ -103,6 +103,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> +    homepage = "https://gitlab.com/virt-viewer/virt-viewer";

https://virt-manager.org may be a better fit. Also I didn't find any clue this is official, could you provide some?
