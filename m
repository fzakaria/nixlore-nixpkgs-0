From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperpyyaml: unbreak
Date: Fri, 20 Mar 2026 12:49:30 +0000
Message-ID: <501624.rc2965597340@nixpkgs.nixlore.dev>
In-Reply-To: <501624.patch.e8589f4cc45d@nixpkgs.nixlore.dev>
References: <501624@nixpkgs.nixlore.dev> <501624.patch.e8589f4cc45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501624#discussion_r2965597340
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruamel-yaml/default.nix b/pkgs/development/python-modules/ruamel-yaml/default.nix
> @@ -19,6 +19,8 @@ buildPythonPackage rec {
>      hash = "sha256-U+tmzSeEnv+Wjr+PC/YfRs2sLaHR81dt1MzumyXDGZM=";
>    };
>  
> +  patches = [ ./loader-max-depth.patch ];

To be submitted upstream, it seems like many projects are doing this on their own, but it doesn't seem right
