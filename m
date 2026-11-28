From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 17:58:03 +0000
Message-ID: <594473.rc4728206587@nixpkgs.nixlore.dev>
In-Reply-To: <594473.rc4728131366@nixpkgs.nixlore.dev>
References: <594473@nixpkgs.nixlore.dev> <594473.rc4728131366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594473#discussion_r4728206587
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -162,5 +162,8 @@ buildNpmPackage (finalAttrs: {
>        jlbribeiro
>      ];
>    }
> -  // lib.optionalAttrs (!webVersion) { mainProgram = "feishin"; };
> +  // lib.optionalAttrs (!webVersion) { mainProgram = "feishin"; }
> +  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && !webVersion) {
> +    mainDarwinApp = "Feishin.app";
> +  };

Thanks for the feedback. I have made the changes you have requested.
