From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.28.0 -> 1.29.0
Date: Sat, 14 Nov 2026 19:31:09 +0000
Message-ID: <587740.rc4575332695@nixpkgs.nixlore.dev>
In-Reply-To: <587740.rc4569342631@nixpkgs.nixlore.dev>
References: <587740@nixpkgs.nixlore.dev> <587740.rc4569342631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587740#discussion_r4575332695
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
> @@ -24,29 +24,26 @@ let
> [...]
>      owner = "element-hq";
>      repo = "matrix-authentication-service";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-5Q4gWJwouMh0DUGEq5bTh0hAHoBw6vBoiEloeRVIeq4=";
> +    hash = "sha256-ZF7hG8ObUby+5FvZt0xpeW0zpGXjW9hoCpn0lX2wc7c=";
>    };
>  
> -  patches = [ ./remove-runtime.patch ];

Yeah sorry I got fooled by a `assume -R` suggestion from `patch` that made me believe it's obsolete. Fixed!
