From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 12:38:50 +0000
Message-ID: <502310.rc3657125686@nixpkgs.nixlore.dev>
In-Reply-To: <502310.rc3655440133@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.rc3655440133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3657125686
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redo-c/package.nix b/pkgs/by-name/re/redo-c/package.nix
> @@ -7,6 +7,9 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "redo-c";
>    version = "0.3";
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

Yes, sorry, I had the wrong file opened when I was adding these to the actual pkg in this PR and changed this one accidentally. Fixed.
