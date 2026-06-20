From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnkparse: init at 1.6.0
Date: Sat, 20 Jun 2026 17:07:45 +0000
Message-ID: <533423.rc3447071912@nixpkgs.nixlore.dev>
In-Reply-To: <533423.rc3447041036@nixpkgs.nixlore.dev>
References: <533423@nixpkgs.nixlore.dev> <533423.rc3447041036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533423#discussion_r3447071912
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -356,6 +356,8 @@ with pkgs;
>  
>    lshw-gui = lshw.override { withGUI = true; };
>  
> +  lnkparse = python3Packages.callPackage ../development/python-modules/lnkparse3 { };

As for the PR title, it is in the `pkgs` readme. Or look at all the other PRs. It would be something like `inkparse: init at $something`
