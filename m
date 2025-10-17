From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] famly-fetch: init at 0.3.0
Date: Fri, 17 Oct 2025 13:26:36 +0000
Message-ID: <452904.rc2440030179@nixpkgs.nixlore.dev>
In-Reply-To: <452904.patch.c33b13959bea@nixpkgs.nixlore.dev>
References: <452904@nixpkgs.nixlore.dev> <452904.patch.c33b13959bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452904#discussion_r2440030179
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/famly-fetch/package.nix b/pkgs/by-name/fa/famly-fetch/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
a bit more convenient to override
