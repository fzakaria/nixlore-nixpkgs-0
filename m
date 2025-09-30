From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdbus-cpp: 2.0.0 -> 2.1.0, fix cmake flags
Date: Tue, 30 Sep 2025 17:39:47 +0000
Message-ID: <447542.rc2392369515@nixpkgs.nixlore.dev>
In-Reply-To: <447542.patch.e572bee1e1ee@nixpkgs.nixlore.dev>
References: <447542@nixpkgs.nixlore.dev> <447542.patch.e572bee1e1ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447542#discussion_r2392369515
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
> @@ -34,8 +35,10 @@ let
>          systemdLibs
>        ];
>  
> +      inherit codegenFlag;

unnecessary
