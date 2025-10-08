From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natscli: 0.2.2 -> 0.3.0
Date: Wed, 08 Oct 2025 06:35:44 +0000
Message-ID: <449585.rc2412720478@nixpkgs.nixlore.dev>
In-Reply-To: <449585@nixpkgs.nixlore.dev>
References: <449585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449585#discussion_r2412720478
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/natscli/package.nix b/pkgs/by-name/na/natscli/package.nix
> @@ -2,40 +2,35 @@
> [...]
> +  version = "0.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "nats-io";
>      repo = "natscli";
> -    tag = "v${version}";
> -    hash = "sha256-5iGU23HsaMuRDcy3qeCJZE3p2ikaIlLnuWyGfCAlMYQ=";
> +    rev = "v${version}";

Should be `tag`. `rev` is no longer the standard.
