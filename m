From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.3.4 -> 0.4.1
Date: Sun, 14 Sep 2025 10:40:11 +0000
Message-ID: <442405.rc2347248053@nixpkgs.nixlore.dev>
In-Reply-To: <442405.patch.5127b0309bea@nixpkgs.nixlore.dev>
References: <442405@nixpkgs.nixlore.dev> <442405.patch.5127b0309bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442405#discussion_r2347248053
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -4,38 +4,57 @@
> [...]
> +  nativeBuildInputs = [
> +    jq
> +    pkg-config
> +  ];
>  
>    buildInputs = [
>      ripgrep
> +    libsecret

why we need libsecret here?
