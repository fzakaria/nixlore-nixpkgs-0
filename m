From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton10-26 -> GE-Proton10-27
Date: Tue, 23 Dec 2025 21:05:12 +0000
Message-ID: <473252.rc2644259862@nixpkgs.nixlore.dev>
In-Reply-To: <473252.patch.81e2896fa9f2@nixpkgs.nixlore.dev>
References: <473252@nixpkgs.nixlore.dev> <473252.patch.81e2896fa9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473252#discussion_r2644259862
X-GitHub-Login: Gliczy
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

Tested from my own build and forgot to check the diff...

The hash is wrong, it should be `sha256-yBPjPb2LzxdgEobuoeSfs3UZ1XUxZF6vIMYF+fAnLA0=`.
