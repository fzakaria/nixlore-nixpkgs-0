From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bleamd: init at 0.1.0
Date: Thu, 07 May 2026 22:40:26 +0000
Message-ID: <516138.rc3205095778@nixpkgs.nixlore.dev>
In-Reply-To: <516138.patch.c86a8884384b@nixpkgs.nixlore.dev>
References: <516138@nixpkgs.nixlore.dev> <516138.patch.c86a8884384b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516138#discussion_r3205095778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleamd/package.nix b/pkgs/by-name/bl/bleamd/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  pname = "bleamd";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "guttermonk";
> +    repo = "bleamd";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
