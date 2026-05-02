From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pkgs-forge: init at 0.4.0
Date: Sat, 02 May 2026 13:55:57 +0000
Message-ID: <512750.rc3176720580@nixpkgs.nixlore.dev>
In-Reply-To: <512750.r4215062891@nixpkgs.nixlore.dev>
References: <512750@nixpkgs.nixlore.dev> <512750.r4215062891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512750#discussion_r3176720580
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pkgs-forge/package.nix b/pkgs/by-name/gi/git-pkgs-forge/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  pname = "git-pkgs-forge";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "git-pkgs";
> +    repo = "forge";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
