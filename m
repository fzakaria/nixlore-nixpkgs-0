From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beekeeper-studio: 5.5.3 -> 5.5.5
Date: Fri, 30 Jan 2026 13:57:21 +0000
Message-ID: <485015.rc2746437026@nixpkgs.nixlore.dev>
In-Reply-To: <485015.patch.3c495e487695@nixpkgs.nixlore.dev>
References: <485015@nixpkgs.nixlore.dev> <485015.patch.3c495e487695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485015#discussion_r2746437026
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchurl {
>        url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${finalAttrs.version}/${asset}";
>        hash = selectSystem {

Please run the update script, so all hashes get updated properly

`nix run "nixpkgs#nix-update" -- -u beekeeper-studio`
