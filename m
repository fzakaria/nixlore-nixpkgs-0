From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binwalk2,python3Packages.binwalk-full: init at 2.4.3
Date: Sun, 04 Jan 2026 02:14:01 +0000
Message-ID: <469982.rc2659267733@nixpkgs.nixlore.dev>
In-Reply-To: <469982.patch.a2b52a299557@nixpkgs.nixlore.dev>
References: <469982@nixpkgs.nixlore.dev> <469982.patch.a2b52a299557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469982#discussion_r2659267733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  pname = "binwalk${lib.optionalString visualizationSupport "-full"}";
> +  version = "2.4.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "OSPG";
> +    repo = "binwalk";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
