From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxytunnel: init at 1.12.3
Date: Fri, 20 Mar 2026 14:59:38 +0000
Message-ID: <501526.rc2966274312@nixpkgs.nixlore.dev>
In-Reply-To: <501526.rc2964862876@nixpkgs.nixlore.dev>
References: <501526@nixpkgs.nixlore.dev> <501526.rc2964862876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501526#discussion_r2966274312
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxytunnel/package.nix b/pkgs/by-name/pr/proxytunnel/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "proxytunnel";
> +  version = "1.12.3";
> +  src = fetchFromGitHub {
> +    owner = "proxytunnel";
> +    repo = finalAttrs.pname;

Precedent: https://github.com/NixOS/nixpkgs/blob/97bfb0f1a3cf04ab71e5df9f95aefa40a93f4b72/pkgs/by-name/gp/gpauth/package.nix#L43
