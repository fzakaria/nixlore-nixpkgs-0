From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contact: init at 1.3.16
Date: Sat, 02 Aug 2025 04:58:45 +0000
Message-ID: <427048.rc2249123512@nixpkgs.nixlore.dev>
In-Reply-To: <427048.rc2244200054@nixpkgs.nixlore.dev>
References: <427048@nixpkgs.nixlore.dev> <427048.rc2244200054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427048#discussion_r2249123512
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/contact/package.nix b/pkgs/by-name/co/contact/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.3.16";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "pdxlocations";
> +    repo = "contact";
> +    tag = version;
> +    hash = "sha256-Fezjvs+aP2Qlp0A6P4/5QogVOHkxRaey9ZkI70va19Y=";

good catch! sorry I bumped the version but not the hash :sweat:
