From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiotools: init at 2.2.3
Date: Tue, 17 Feb 2026 16:07:00 +0000
Message-ID: <490797.rc2817838083@nixpkgs.nixlore.dev>
In-Reply-To: <490797.rc2813752175@nixpkgs.nixlore.dev>
References: <490797@nixpkgs.nixlore.dev> <490797.rc2813752175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490797#discussion_r2817838083
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiotools/default.nix b/pkgs/development/python-modules/aiotools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "aiotools";
> +  version = "2.2.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "achimnol";
> +    repo = "aiotools";
> +    rev = version;

fixed. also changed to `tag = "${finalAttrs.version}";` with the corresponding change: `buildPythonPackage (finalAttrs: {`
