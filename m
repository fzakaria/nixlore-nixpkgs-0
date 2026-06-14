From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixbang: migrate to pyproject; use tag and hash
Date: Sun, 14 Jun 2026 22:07:25 +0000
Message-ID: <530369.rc3410335280@nixpkgs.nixlore.dev>
In-Reply-To: <530369.patch.0278e352c244@nixpkgs.nixlore.dev>
References: <530369@nixpkgs.nixlore.dev> <530369.patch.0278e352c244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530369#discussion_r3410335280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbang/package.nix b/pkgs/by-name/ni/nixbang/package.nix
> @@ -4,17 +4,19 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "madjar";
>      repo = "nixbang";
> -    rev = version;
> -    sha256 = "1kzk53ry60i814wa6n9y2ni0bcxhbi9p8gdv10b974gf23mhi8vc";
> +    tag = finalAttrs.version;
> +    hash = "sha256-bKMI6xDukZMWCLs9dFNcsLMFohU+WaM4CSgC4/Mo888=";
>    };

```suggestion

  build-system = with python3Packages; [ setuptools ];

```
