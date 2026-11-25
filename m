From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mandoc: modernize
Date: Wed, 25 Nov 2026 09:43:29 +0000
Message-ID: <530530.rc4693022932@nixpkgs.nixlore.dev>
In-Reply-To: <530530.patch.a3194194fafb@nixpkgs.nixlore.dev>
References: <530530@nixpkgs.nixlore.dev> <530530.patch.a3194194fafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530530#discussion_r4693022932
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mandoc/package.nix b/pkgs/by-name/ma/mandoc/package.nix
> @@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    __structuredAttrs = true;
> +  strictDeps = true;

This change is in the wrong commit.
