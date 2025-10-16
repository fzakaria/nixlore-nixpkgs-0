From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tocaia: init at 0.9.0
Date: Thu, 16 Oct 2025 13:14:40 +0000
Message-ID: <452481.rc2435870989@nixpkgs.nixlore.dev>
In-Reply-To: <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
References: <452481@nixpkgs.nixlore.dev> <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452481#discussion_r2435870989
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocaia/package.nix b/pkgs/by-name/to/tocaia/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "manipuladordedados";
> +    repo = "tocaia";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Np+Awn5KGoAbeoUEkcAeVwnNCqI2Iy+19Zj1RkNfgXU=";
> +  };
> +
> +  meta = {

the meta line is appearing twice
