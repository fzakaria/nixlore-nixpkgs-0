From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lenovo-legion: use unstable update script; build with qt6
Date: Thu, 16 Oct 2025 11:59:00 +0000
Message-ID: <452491.rc2435632583@nixpkgs.nixlore.dev>
In-Reply-To: <452491.patch.d3f93869f6b3@nixpkgs.nixlore.dev>
References: <452491@nixpkgs.nixlore.dev> <452491.patch.d3f93869f6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452491#discussion_r2435632583
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -4,12 +4,14 @@
> [...]
> +  qtbase,
>  }:
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "lenovo-legion-app";
> -  version = "0.0.21-unstable-2025-07-11";
> -  format = "setuptools";
> +  version = "0.0.20-unstable-2025-07-11";

This is wrong, I think we're at 0.0.20 + 1 commit
