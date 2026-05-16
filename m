From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] paperless-ngx-beta: init at 3.0.0-beta.rc1
Date: Sat, 16 May 2026 02:12:31 +0000
Message-ID: <517478.rc3251832133@nixpkgs.nixlore.dev>
In-Reply-To: <517478.patch.09e3c1c0699d@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev> <517478.patch.09e3c1c0699d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478#discussion_r3251832133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -3,375 +3,319 @@
> [...]
> +      ];
> +    };
> +  in
> +  {
> +    pname = "paperless-ngx";
> +    pyproject = true;
>  
> -  frontend = stdenv.mkDerivation (finalAttrs: {

We can just keep this in the same file and also avoid a bunch of reformatting.
