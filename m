From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scramp: update src to reflect upstream move to Codeberg
Date: Thu, 30 Apr 2026 19:44:24 +0000
Message-ID: <497952.rc3170444587@nixpkgs.nixlore.dev>
In-Reply-To: <497952.patch.83b4d3a1e664@nixpkgs.nixlore.dev>
References: <497952@nixpkgs.nixlore.dev> <497952.patch.83b4d3a1e664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497952#discussion_r3170444587
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scramp/default.nix b/pkgs/development/python-modules/scramp/default.nix
> @@ -14,7 +14,7 @@ buildPythonPackage rec {
>    version = "1.4.5";
>    pyproject = true;
>  
> -  src = fetchFromGitHub {
> +  src = fetchFromCodeberg {
>      owner = "tlocke";
>      repo = "scramp";
>      rev = version;

```suggestion
    tag = version;
```
