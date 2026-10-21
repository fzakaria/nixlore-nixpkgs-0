From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comby: 1.8.1 -> 1.8.1-unstable-2026-06-08
Date: Wed, 21 Oct 2026 10:02:04 +0000
Message-ID: <573092.rc4335477054@nixpkgs.nixlore.dev>
In-Reply-To: <573092.patch.5fa281ee6a85@nixpkgs.nixlore.dev>
References: <573092@nixpkgs.nixlore.dev> <573092.patch.5fa281ee6a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573092#discussion_r4335477054
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -9,45 +9,37 @@
> [...]
>  
>        src = fetchFromGitHub {
>          owner = "comby-tools";
>          repo = "comby";
> -        rev = version;
> -        sha256 = "sha256-yQrfSzJgJm0OWJxhxst2XjZULIVHeEfPMvMIwH7BYDc=";
> +        rev = "3b6bdff7bc3b50361b621da9db030152772e7e6b";
> +        sha256 = "sha256-1BbsHnvJ/h99zZb5qKlQpXMsV5xW0idpJWt/SQEOd6M=";

```suggestion
        hash = "sha256-1BbsHnvJ/h99zZb5qKlQpXMsV5xW0idpJWt/SQEOd6M=";
```

I’ve heard that the “hash” attribute is preferred.
