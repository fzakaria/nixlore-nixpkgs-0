From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiotools: init at 2.2.3
Date: Mon, 16 Feb 2026 19:13:50 +0000
Message-ID: <490797.rc2813756481@nixpkgs.nixlore.dev>
In-Reply-To: <490797.patch.66eed0be94e5@nixpkgs.nixlore.dev>
References: <490797@nixpkgs.nixlore.dev> <490797.patch.66eed0be94e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490797#discussion_r2813756481
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiotools/default.nix b/pkgs/development/python-modules/aiotools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  pythonImportsCheck = [ "aiotools" ];
> +
> +  meta = {
> +    description = "Idiomatic asyncio utilities";
> +    homepage = "https://github.com/achimnol/aiotools";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

add yourself as a maintainer or find a willing adopter. nixpkgs policy is to not allow new packages without maintainers
