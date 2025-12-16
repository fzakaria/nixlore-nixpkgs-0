From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofdpi: 0.12.0 -> 1.2.0
Date: Tue, 16 Dec 2025 16:21:28 +0000
Message-ID: <471328.rc2623935325@nixpkgs.nixlore.dev>
In-Reply-To: <471328.patch.2873fc1621b4@nixpkgs.nixlore.dev>
References: <471328@nixpkgs.nixlore.dev> <471328.patch.2873fc1621b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471328#discussion_r2623935325
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
> @@ -1,26 +1,40 @@
> [...]
> +  ];
>  
>    meta = {
>      homepage = "https://github.com/xvzc/SpoofDPI";
>      description = "Simple and fast anti-censorship tool written in Go";
> +    mainProgram = "${finalAttrs.pname}";
>      license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;

There's no need AFAIK, buildGoModule sets this by default
