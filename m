From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dr14_tmeter: 1.0.16 -> unstable-20250927
Date: Sun, 23 Nov 2025 04:16:43 +0000
Message-ID: <458923.rc2553762913@nixpkgs.nixlore.dev>
In-Reply-To: <458923.patch.8f58d081214c@nixpkgs.nixlore.dev>
References: <458923@nixpkgs.nixlore.dev> <458923.patch.8f58d081214c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458923#discussion_r2553762913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dr14_tmeter/package.nix b/pkgs/by-name/dr/dr14_tmeter/package.nix
> @@ -5,22 +5,23 @@
> [...]
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication {
>    pname = "dr14_tmeter";
> -  version = "1.0.16";
> +  version = "unstable-20250927";
>    format = "setuptools";
>  
>    disabled = !python3Packages.isPy3k;

```suggestion
```
python 2 is dead
