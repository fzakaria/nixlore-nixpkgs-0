From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks-{web,desktop}: synchronize updating gomuks-desktop with gomuks-web
Date: Wed, 12 Aug 2026 23:03:30 +0000
Message-ID: <547270.rc3770996826@nixpkgs.nixlore.dev>
In-Reply-To: <547270.patch.964489f4bdb7@nixpkgs.nixlore.dev>
References: <547270@nixpkgs.nixlore.dev> <547270.patch.964489f4bdb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547270#discussion_r3770996826
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -76,14 +82,51 @@ buildGoModule (finalAttrs: {
> [...]
> +      ];
> +    })
> +  ];
>  
>    meta = {
>      mainProgram = "gomuks-web";
>      description = "Matrix client written in Go";
>      homepage = "https://github.com/tulir/gomuks";

(Observation) This and the update script use old repo name.
