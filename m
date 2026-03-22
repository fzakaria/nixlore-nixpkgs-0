From: "NullString1" <NullString1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objection: fix missing android dependencies and objection agent
Date: Sun, 22 Mar 2026 19:51:21 +0000
Message-ID: <498541.rc2971994047@nixpkgs.nixlore.dev>
In-Reply-To: <498541.rc2970029185@nixpkgs.nixlore.dev>
References: <498541@nixpkgs.nixlore.dev> <498541.rc2970029185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498541#discussion_r2971994047
X-GitHub-Login: NullString1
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

Sorted platform attr. 

No, with scripts disabled (as they need network access), build fails without manually fetching the binding
