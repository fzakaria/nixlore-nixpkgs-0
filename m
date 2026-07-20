From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] extera-next: init at unstable-2026-07-17
Date: Mon, 20 Jul 2026 07:46:32 +0000
Message-ID: <543540.rc3612702239@nixpkgs.nixlore.dev>
In-Reply-To: <543540.patch.8b75215ec9c3@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev> <543540.patch.8b75215ec9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540#discussion_r3612702239
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ExteraApp";
> +      repo = "Extera";
> +      rev = "33a075b212f84e37b6e9587e4d465088c23131ae";
> +      sha256 = "sha256-u1eTuzhzHae0P3VK8KOo87cIvu++a4Hj3w6r9nWNcvY=";
> +    };
> +
> +    inherit pubspecLock;

Maybe just do this directly? Move the declaration from the let..in block to here
