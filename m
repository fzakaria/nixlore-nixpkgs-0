From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.28.0 -> 1.29.0
Date: Fri, 13 Nov 2026 22:23:12 +0000
Message-ID: <587740.rc4569342631@nixpkgs.nixlore.dev>
In-Reply-To: <587740.patch.353a9b5cff35@nixpkgs.nixlore.dev>
References: <587740@nixpkgs.nixlore.dev> <587740.patch.353a9b5cff35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587740#discussion_r4569342631
X-GitHub-Login: NickCao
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

Yeah we still need this patch.
