From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autoswitch virtualenv init
Date: Thu, 19 Mar 2026 12:12:54 +0000
Message-ID: <501136.rc2959642857@nixpkgs.nixlore.dev>
In-Reply-To: <501136.patch.801d8d645b95@nixpkgs.nixlore.dev>
References: <501136@nixpkgs.nixlore.dev> <501136.patch.801d8d645b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501136#discussion_r2959642857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoswitch-virtualenv/package.nix b/pkgs/by-name/au/autoswitch-virtualenv/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "autoswitch-virtualenv";
> +  version = "3.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "MichaelAquilina";
> +    repo = "zsh-autoswitch-virtualenv";
> +    rev = "3.9.0";
> +    sha256 = "sha256-j2YX+OcYbvS2G/KUNzcWbJepm9bZlegp1r8ZjcY6Nnw=";

```suggestion
    hash = "sha256-j2YX+OcYbvS2G/KUNzcWbJepm9bZlegp1r8ZjcY6Nnw=";
```
