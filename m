From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixelmatch: init at 0.3.0 and fix folium
Date: Mon, 08 Sep 2025 12:42:58 +0000
Message-ID: <439528.rc2330128865@nixpkgs.nixlore.dev>
In-Reply-To: <439528.patch.3fc9b782ef7f@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev> <439528.patch.3fc9b782ef7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528#discussion_r2330128865
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/folium/default.nix b/pkgs/development/python-modules/folium/default.nix
> @@ -52,24 +54,26 @@ buildPythonPackage rec {
>      nbconvert
>      pandas
>      pillow
> +    pixelmatch
>      pytestCheckHook
> +    selenium
> +    # chromedriver

```suggestion
```
