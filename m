From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgda5: fix C23 md5c.c build
Date: Tue, 21 Apr 2026 15:09:33 +0000
Message-ID: <511829.rc3118434764@nixpkgs.nixlore.dev>
In-Reply-To: <511829.patch.a9dd7677b63b@nixpkgs.nixlore.dev>
References: <511829@nixpkgs.nixlore.dev> <511829.patch.a9dd7677b63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511829#discussion_r3118434764
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgda5/package.nix b/pkgs/by-name/li/libgda5/package.nix
> @@ -48,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # Fix configure detection of features with c99.
>      ./0001-gcc14-fix.patch
>  
> +    # Fix K&R-style MD5 definitions that fail under C23.
> +    ./0002-c23-md5c.patch

Upstream?
