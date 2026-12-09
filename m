From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jinja2-cli: add jonasfranke to maintainers
Date: Wed, 09 Dec 2026 23:56:03 +0000
Message-ID: <599798.rc4865485571@nixpkgs.nixlore.dev>
In-Reply-To: <599798.rc4864679929@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev> <599798.rc4864679929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798#discussion_r4865485571
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
> @@ -49,11 +55,13 @@ python3.pkgs.buildPythonApplication rec {
>      yaml = [ pyyaml ];
>    };
>  
> +  passthru.updateScript = nix-update-script { };

Okay, sorry for the confusion.
