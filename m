From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: init mkdocs-table-reader-plugin at 3.1.0
Date: Sun, 31 Aug 2025 23:01:20 +0000
Message-ID: <439002.rc2312664470@nixpkgs.nixlore.dev>
In-Reply-To: <439002.patch.0226752420f0@nixpkgs.nixlore.dev>
References: <439002@nixpkgs.nixlore.dev> <439002.patch.0226752420f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439002#discussion_r2312664470
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-table-reader-plugin/default.nix b/pkgs/development/python-modules/mkdocs-table-reader-plugin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "mkdocs-table-reader-plugin";
> +  version = "3.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "timvink";
> +    repo = "mkdocs-table-reader-plugin";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
