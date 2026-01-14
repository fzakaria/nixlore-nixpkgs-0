From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime: init at 3.3.0
Date: Wed, 14 Jan 2026 07:45:59 +0000
Message-ID: <477070.rc2689339962@nixpkgs.nixlore.dev>
In-Reply-To: <477070.patch.87535e3f86ba@nixpkgs.nixlore.dev>
References: <477070@nixpkgs.nixlore.dev> <477070.patch.87535e3f86ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477070#discussion_r2689339962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  ffmpeg,
> +}:
> +let
> +  version = "3.3.0";
> +  src = fetchFromGitHub {
> +    owner = "5rahim";
> +    repo = "seanime";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
