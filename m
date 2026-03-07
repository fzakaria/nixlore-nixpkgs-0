From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Sat, 07 Mar 2026 14:39:45 +0000
Message-ID: <496253.rc2899831303@nixpkgs.nixlore.dev>
In-Reply-To: <496253.rc2891567654@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.rc2891567654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2899831303
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -22,133 +19,86 @@
> [...]
> -    '';
> -  in
> +    ''
> +    + countGrammarsCheck
> +  );
> +in
> +
> +runCommand "helix-wrapped"

Done
