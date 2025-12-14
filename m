From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.10.3 -> 1.13.1
Date: Sun, 14 Dec 2025 05:29:48 +0000
Message-ID: <458076.rc2616741250@nixpkgs.nixlore.dev>
In-Reply-To: <458076.rc2519387399@nixpkgs.nixlore.dev>
References: <458076@nixpkgs.nixlore.dev> <458076.rc2519387399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458076#discussion_r2616741250
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -65,11 +77,15 @@ buildNpmPackage (finalAttrs: {
>      cp "${inter}/share/fonts/truetype/InterVariable.ttf" src/app/Inter.ttf
>    '';
>  
> -  preBuild = "npx drizzle-kit generate --dialect ${db true} --schema ./server/db/${db false}/schema.ts --name migration --out init";
> +  preBuild = "npx drizzle-kit generate --dialect ${db true} --schema ./server/db/${db false}/schema/ --out init";

@jackrosenberg this might have been lost during a rebase
