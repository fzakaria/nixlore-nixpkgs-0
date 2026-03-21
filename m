From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objection: fix missing android dependencies and objection agent
Date: Sat, 21 Mar 2026 19:22:22 +0000
Message-ID: <498541.rc2970029185@nixpkgs.nixlore.dev>
In-Reply-To: <498541.patch.707bac656942@nixpkgs.nixlore.dev>
References: <498541@nixpkgs.nixlore.dev> <498541.patch.707bac656942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498541#discussion_r2970029185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -2,31 +2,114 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "sensepost";
>      repo = "objection";
>      tag = version;
>      hash = "sha256-xOqBYwpq46czRZggTNmNcqGqTA8omTLiOeZaF7zSvxo=";
>    };
>  
> +  fridaNodeBinding = fetchurl (

Please allow us to access the platforms from the attr...
