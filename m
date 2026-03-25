From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nglview: fix build
Date: Wed, 25 Mar 2026 09:27:20 +0000
Message-ID: <502634.rc2986918005@nixpkgs.nixlore.dev>
In-Reply-To: <502634.rc2983119751@nixpkgs.nixlore.dev>
References: <502634@nixpkgs.nixlore.dev> <502634.rc2983119751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502634#discussion_r2986918005
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nglview/default.nix b/pkgs/development/python-modules/nglview/default.nix
> @@ -18,32 +17,23 @@
> [...]
> -    owner = "nglviewer";
> -    repo = "nglview";
> -    tag = "v${version}";
> -    hash = "sha256-Dacsg3+asY0THJ5qrM7+IZCnc2rhCOrbOfN7Xai63Ac=";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-LAz/LFseKgpy4zkwh85ErgMIUkxapflTV4EtPtvCboM=";
>    };

> So why exactly haven't you tried to fix it?  

I've tried with the simplest approach I could find that reduces complexity. Apparently this is not what you are looking for and that is fine. Should we close this PR, I open a issue and you fix as you see fit?
