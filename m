From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolreader: fix build & 3.2.57 -> 3.2.58
Date: Tue, 30 Dec 2025 04:34:54 +0000
Message-ID: <466281.rc2652196002@nixpkgs.nixlore.dev>
In-Reply-To: <466281.rc2573238712@nixpkgs.nixlore.dev>
References: <466281@nixpkgs.nixlore.dev> <466281.rc2573238712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466281#discussion_r2652196002
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coolreader/default.nix b/pkgs/applications/misc/coolreader/default.nix
> @@ -2,25 +2,34 @@
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/buggins/coolreader/commit/fc4baf7cbb71ba7a47b174870dacf0e4ec93b6bf.patch";
> +      hash = "sha256-CehPJ85GZXhibUZlvrYdR2M1DuZ1LTrMwvRmvaFsRb4=";
> +    })
> +  ];
> +

yes
