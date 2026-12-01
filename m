From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytoolconfig: 1.3.1 -> 1.4.0
Date: Tue, 01 Dec 2026 21:14:00 +0000
Message-ID: <596001.rc4761081858@nixpkgs.nixlore.dev>
In-Reply-To: <596001.rc4753101278@nixpkgs.nixlore.dev>
References: <596001@nixpkgs.nixlore.dev> <596001.rc4753101278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596001#discussion_r4761081858
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytoolconfig/default.nix b/pkgs/development/python-modules/pytoolconfig/default.nix
> @@ -15,26 +15,26 @@
> [...]
>  
>    outputs = [
>      "out"
>      "doc"
>    ];
>  
> -  env.PDM_PEP517_SCM_VERSION = version;
> +  env.PDM_PEP517_SCM_VERSION = finalAttrs.version;

Already handled by pkgs/development/python-modules/pdm-backend/setup-hook.sh? This can be dropped.
