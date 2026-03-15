From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code2prompt: use new cargo fetcher, 1.1.0 -> 4.2.0, modernize
Date: Sun, 15 Mar 2026 19:03:48 +0000
Message-ID: <487812.rc2937196465@nixpkgs.nixlore.dev>
In-Reply-To: <487812.patch.ef767014902d@nixpkgs.nixlore.dev>
References: <487812@nixpkgs.nixlore.dev> <487812.patch.ef767014902d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487812#discussion_r2937196465
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
> @@ -4,31 +4,30 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "mufeedvh";
>      repo = "code2prompt";
> -    rev = "v${finalAttrs.version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-KZqh0Vq4Mn56PhUO1JUzVpNBAGOZqUAsj31Cj5K+Lyk=";
>    };

hash unchanged
