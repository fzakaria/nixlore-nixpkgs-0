From: "snifexx" <snifexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Tue, 30 Jun 2026 12:53:52 +0000
Message-ID: <536666.rc3498854760@nixpkgs.nixlore.dev>
In-Reply-To: <536666.rc3494675309@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.rc3494675309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3498854760
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7048,6 +7050,7 @@ with pkgs;
>    ### DEVELOPMENT / HARE
>  
>    hareHook = callPackage ../by-name/ha/hare/hook.nix { };
> +  hareToolsHook = callPackage ../by-name/ha/haretoolshook/package.nix { };

 Yes thank you I didn't notice! I saw in the documentation that packages are automatically added to top-level, forgot to remove this line. Sorry!
