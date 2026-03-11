From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc.libbpf-tools: init at 0.37.0
Date: Wed, 11 Mar 2026 05:57:11 +0000
Message-ID: <488231.rc2916095436@nixpkgs.nixlore.dev>
In-Reply-To: <488231.rc2780477806@nixpkgs.nixlore.dev>
References: <488231@nixpkgs.nixlore.dev> <488231.rc2780477806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488231#discussion_r2916095436
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
> @@ -19,20 +20,59 @@
> [...]
> -  pyproject = false;
>  
>    src = fetchFromGitHub {
>      owner = "iovisor";
>      repo = "bcc";
>      tag = "v${version}";
> -    hash = "sha256-eP/VEq7cPALi2oDKAZFQGQ3NExdmcBKyi6ddRZiYmbI=";
> +    fetchSubmodules = true;

I will see what I can do.
