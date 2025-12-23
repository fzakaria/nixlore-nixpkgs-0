From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton10-26 -> GE-Proton10-27
Date: Tue, 23 Dec 2025 22:16:48 +0000
Message-ID: <473252.rc2644362935@nixpkgs.nixlore.dev>
In-Reply-To: <473252.rc2644259862@nixpkgs.nixlore.dev>
References: <473252@nixpkgs.nixlore.dev> <473252.rc2644259862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473252#discussion_r2644362935
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -9,11 +9,11 @@
> [...]
>    pname = "proton-ge-bin";
> -  version = "GE-Proton10-26";
> +  version = "GE-Proton10-27";
>  
>    src = fetchzip {
>      url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}.tar.gz";
> -    hash = "sha256-Q5bKTDn3sTgp4mbsevOdN3kcdRsyKylghXqM2I2cYq8=";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";

Reason is likley that the artifacts attached to the release (and that we download) are ~2h younger than the PR (if i saw correctly). So either they have been repushed/rebuild or the build was not ready when the PR was created.

Can confirm the corrected hashes.
