From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.timelength: init at 3.0.2
Date: Mon, 13 Oct 2025 09:54:05 +0000
Message-ID: <451619.rc2425759322@nixpkgs.nixlore.dev>
In-Reply-To: <451619.patch.3fe6486b2ac0@nixpkgs.nixlore.dev>
References: <451619@nixpkgs.nixlore.dev> <451619.patch.3fe6486b2ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451619#discussion_r2425759322
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timelength/default.nix b/pkgs/development/python-modules/timelength/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "timelength";
> +  version = "3.0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "EtorixDev";
> +    repo = "timelength";
> +    tag = "v${version}";

we will need the hash for this one :)
