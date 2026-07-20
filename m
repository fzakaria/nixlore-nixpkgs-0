From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp3: fix Darwin build
Date: Mon, 20 Jul 2026 00:07:22 +0000
Message-ID: <513484.rc3611611902@nixpkgs.nixlore.dev>
In-Reply-To: <513484.rc3236895051@nixpkgs.nixlore.dev>
References: <513484@nixpkgs.nixlore.dev> <513484.rc3236895051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3611611902
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -81,6 +83,40 @@ let
>        pygobject3
>      ]
>    );
> +
> +  librsvgForGimp =

I agree, but same as https://github.com/NixOS/nixpkgs/pull/513484#discussion_r3213416232, keeping the scope of this PR to GIMP until a consensus is reached on how to fix it. Other PRs may be opened as that happens. 

Thank you for sharing the existing PR, I tried it and found it to not work with recent changes in master, I commented over there
