From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: 2.1.0 -> 2.3.0
Date: Wed, 12 Nov 2025 00:16:36 +0000
Message-ID: <460768.rc2516245750@nixpkgs.nixlore.dev>
In-Reply-To: <460768.rc2516128074@nixpkgs.nixlore.dev>
References: <460768@nixpkgs.nixlore.dev> <460768.rc2516128074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460768#discussion_r2516245750
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
> @@ -25,15 +25,15 @@
> [...]
>    pname = "multiviewer-for-f1";
> -  version = "2.1.0";
> +  version = "2.3.0";
>  
>    src = fetchurl {
>      url = "https://releases.multiviewer.dev/download/${id}/multiviewer_${version}_amd64.deb";
> -    sha256 = "sha256-H+tt2FiT1UxkWBxpuyOIUjRMOMl7kN/SFH/WqoRdVUU=";
> +    sha256 = "sha256-Uc4db2o4XBV9eRNugxS6pA9Z5YhjY5QnEkwOICXmUwc=";

Sorry, the change is totally unnecessary for this PR. If you want, you can open a PR making exactly the changes you are requesting. I am only updating the package to “keep it” up to date.
