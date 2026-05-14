From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quota-tracker: init at 0.1.35
Date: Thu, 14 May 2026 18:36:15 +0000
Message-ID: <520142.rc3243482198@nixpkgs.nixlore.dev>
In-Reply-To: <520142.patch.902d10dd5229@nixpkgs.nixlore.dev>
References: <520142@nixpkgs.nixlore.dev> <520142.patch.902d10dd5229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142#discussion_r3243482198
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quota-tracker/package.nix b/pkgs/by-name/qu/quota-tracker/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +let
> +  pname = "quota-tracker";
> +  version = "0.1.29";
> +
> +  src = fetchFromGitHub {
> +    owner = "Thomas97460";
> +    repo = "quota-tracker";
> +    rev = "e14c719707b5d6c26efe45572b232ede26ab44c8";

you have a version, why pin to a commit? better to use `tag` instead
