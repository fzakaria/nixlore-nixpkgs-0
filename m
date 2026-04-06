From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.33.2 -> 2.34.24
Date: Mon, 06 Apr 2026 16:16:25 +0000
Message-ID: <501614.rc3040409316@nixpkgs.nixlore.dev>
In-Reply-To: <501614.rc3037540997@nixpkgs.nixlore.dev>
References: <501614@nixpkgs.nixlore.dev> <501614.rc3037540997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501614#discussion_r3040409316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
> @@ -54,28 +54,29 @@ let
> [...]
>      repo = "aws-cli";
>      tag = version;
> -    hash = "sha256-dAtcYDdrZASrwBjQfnZ4DUR4F5WhY59/UX92QcILavs=";
> +    hash = "sha256-PDoztQYKfH6FjdSyMQGsT8No3LB56naQ/AxTPN/dslQ=";
>    };
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \

We should try patching that extra validation out.
