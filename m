From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-nerdy: init at 0.0.8
Date: Tue, 19 Aug 2025 04:54:33 +0000
Message-ID: <434862.rc2284056184@nixpkgs.nixlore.dev>
In-Reply-To: <434862.patch.afdb7f1ebf42@nixpkgs.nixlore.dev>
References: <434862@nixpkgs.nixlore.dev> <434862.patch.afdb7f1ebf42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434862#discussion_r2284056184
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-nerdy/package.nix b/pkgs/by-name/ro/rofi-nerdy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "rofi-nerdy";
> +  version = "0.0.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "Rolv-Apneseth";
> +    repo = "rofi-nerdy";
> +    rev = "v0.0.7";

...like this
```suggestion
    tag = "v${finalAttrs.version}";
```
(also 'rev' is only used for commit hashes now)
