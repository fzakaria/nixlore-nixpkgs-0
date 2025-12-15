From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Mon, 15 Dec 2025 00:49:05 +0000
Message-ID: <470797.rc2617652713@nixpkgs.nixlore.dev>
In-Reply-To: <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2617652713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -70,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> +  postPatch = lib.optionalString withPico ''

I generally prefer declarative then imperative grouping as described in https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md

The imperative stuff would ideally disappear eventually.
