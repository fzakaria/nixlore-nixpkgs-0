From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvemap: rename -> vulnx
Date: Wed, 29 Oct 2025 21:19:10 +0000
Message-ID: <456695.rc2475528228@nixpkgs.nixlore.dev>
In-Reply-To: <456695.patch.e7cecb4ef2b4@nixpkgs.nixlore.dev>
References: <456695@nixpkgs.nixlore.dev> <456695.patch.e7cecb4ef2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456695#discussion_r2475528228
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulnx/package.nix b/pkgs/by-name/vu/vulnx/package.nix
> @@ -27,11 +27,11 @@ buildGoModule rec {
>    ];
>  
>    meta = {
> -    description = "Tool to work with CVEs";
> +    description = "Modern CLI for exploring vulnerability data with powerful search, filtering, and analysis capabilities.";

This should go into `longDescription`. I try to keep the descriptions free of "marketing buzz".
