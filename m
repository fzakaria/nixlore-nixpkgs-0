From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Fri, 27 Mar 2026 12:39:22 +0000
Message-ID: <501591.rc3000768592@nixpkgs.nixlore.dev>
In-Reply-To: <501591.rc2997858848@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev> <501591.rc2997858848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#discussion_r3000768592
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/themes/itg3encore.nix b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  meta = {
> +    description = "An upgraded port of ITG3's Encore theme";
> +    homepage = "https://github.com/DarkBahamut162/itg3encore";
> +    # No license specified in the repository

Since this is not commercial software, I would assume that using the free license is fine.

In any case I have opened an issue upstream: https://github.com/DarkBahamut162/itg3encore/issues/16
