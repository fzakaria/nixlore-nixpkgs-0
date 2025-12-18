From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grunt-cli: init at 1.5.0, nodePackages.grunt-cli: drop
Date: Thu, 18 Dec 2025 23:08:38 +0000
Message-ID: <472069.rc2632938854@nixpkgs.nixlore.dev>
In-Reply-To: <472069.patch.393f9d3a55af@nixpkgs.nixlore.dev>
References: <472069@nixpkgs.nixlore.dev> <472069.patch.393f9d3a55af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472069#discussion_r2632938854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grunt-cli/package.nix b/pkgs/by-name/gr/grunt-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "grunt-cli";
> +  version = "1.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "gruntjs";
> +    repo = "grunt-cli";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
