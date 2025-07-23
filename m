From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vacuum-tube: init at 1.3.15
Date: Wed, 23 Jul 2025 19:52:33 +0000
Message-ID: <427703.rc2226506386@nixpkgs.nixlore.dev>
In-Reply-To: <427703.patch.788d47d8c312@nixpkgs.nixlore.dev>
References: <427703@nixpkgs.nixlore.dev> <427703.patch.788d47d8c312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427703#discussion_r2226506386
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vacuum-tube/package.nix b/pkgs/by-name/va/vacuum-tube/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +buildNpmPackage rec {
> +  name = "vacuum-tube";
> +  version = "1.3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "shy1132";
> +    repo = "VacuumTube";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
