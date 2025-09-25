From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espeak-ng: Fix cross-compiled issues
Date: Thu, 25 Sep 2025 20:16:21 +0000
Message-ID: <445958.rc2380228918@nixpkgs.nixlore.dev>
In-Reply-To: <445958.rc2378617563@nixpkgs.nixlore.dev>
References: <445958@nixpkgs.nixlore.dev> <445958.rc2378617563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445958#discussion_r2380228918
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
> @@ -59,22 +60,21 @@ in
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "espeak-ng";
>      repo = "espeak-ng";
> -    tag = version;
> -    hash = "sha256-mmh5QPSVD5YQ0j16R+bEL5vcyWLtTNOJ/irBNzWY3ro=";
> +    rev = "0d451f8c1c6ae837418b823bd9c4cbc574ea9ff5";
> +    hash = "sha256-wpPi+YjSLhsEWfE3KEbL4A7o48qtz9fLRZ/u4xGOM2g=";

sorry. I saw this and choose to change as little as possible. Resolved now
