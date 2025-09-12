From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.appium-python-client: init at 5.2.4
Date: Fri, 12 Sep 2025 15:54:53 +0000
Message-ID: <440097.rc2344675829@nixpkgs.nixlore.dev>
In-Reply-To: <440097.patch.e1fd483fd77f@nixpkgs.nixlore.dev>
References: <440097@nixpkgs.nixlore.dev> <440097.patch.e1fd483fd77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440097#discussion_r2344675829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appium-python-client/default.nix b/pkgs/development/python-modules/appium-python-client/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  selenium,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Appium-Python-Client";
> +  version = "5.2.2";
> +
> +  pyproject = true;

```suggestion
  pname = "appium-python-client";
  version = "5.2.2";
  pyproject = true;
```
we normalize attrs and pnames and they should ideally match.
