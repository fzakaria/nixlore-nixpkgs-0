From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Sun, 08 Mar 2026 17:59:34 +0000
Message-ID: <497465.rc2902199845@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc2901678602@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc2901678602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r2902199845
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +    '';
> +
> +    outputHash = "sha256-nJUgJoT2HNSjzzUDZ2aRhTJFcfTDQvuoQ4F42Fz+/90=";
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +  };
> +
> +  strictDeps = true;

Intentional in both places: `strictDeps` is per derivation, so the fixed-output `node_modules` build and the final package build each need their own setting.
