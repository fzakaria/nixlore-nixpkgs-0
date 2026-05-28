From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.exfat-raw: init at 0.1.2
Date: Thu, 28 May 2026 19:21:10 +0000
Message-ID: <524550.rc3320153955@nixpkgs.nixlore.dev>
In-Reply-To: <524550.patch.d98567571450@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev> <524550.patch.d98567571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550#discussion_r3320153955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "exfat-raw";
> +  version = "0.1.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "MBanucu";
> +    repo = "exfat-raw";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
