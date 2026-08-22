From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Sat, 22 Aug 2026 19:25:00 +0000
Message-ID: <519494.rc3836825369@nixpkgs.nixlore.dev>
In-Reply-To: <519494.rc3814892858@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.rc3814892858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3836825369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10910,4 +10910,11 @@ with pkgs;
>    };
>  
>    feishin-web = feishin.override { webVersion = true; };
> +  rosecFull = pkgs.rosec.override {

The ordering right now is just best effort 😅
