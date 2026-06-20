From: "kephas" <kephas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnkparse: init at 1.6.0
Date: Sat, 20 Jun 2026 17:02:49 +0000
Message-ID: <533423.rc3447060224@nixpkgs.nixlore.dev>
In-Reply-To: <533423.rc3447041036@nixpkgs.nixlore.dev>
References: <533423@nixpkgs.nixlore.dev> <533423.rc3447041036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533423#discussion_r3447060224
X-GitHub-Login: kephas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -356,6 +356,8 @@ with pkgs;
>  
>    lshw-gui = lshw.override { withGUI = true; };
>  
> +  lnkparse = python3Packages.callPackage ../development/python-modules/lnkparse3 { };

I didn't see anything about the title in the PR template, can you point where are the guidelines in the documentation?

Also, I'm confused, @GraysonTinker told me to remove the package from `by-name` and you the contrary. So what should I do?
