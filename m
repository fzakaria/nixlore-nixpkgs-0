From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fava-dashboards: 1.2.0 -> 2.0.0b2
Date: Tue, 03 Feb 2026 14:28:34 +0000
Message-ID: <477058.rc2759372891@nixpkgs.nixlore.dev>
In-Reply-To: <477058.rc2661754396@nixpkgs.nixlore.dev>
References: <477058@nixpkgs.nixlore.dev> <477058.rc2661754396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477058#discussion_r2759372891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
> @@ -37,8 +37,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "Custom Dashboards for Beancount in Fava";
>      homepage = "https://github.com/andreasgerstmayr/fava-dashboards";
> -    changelog = "https://github.com/andreasgerstmayr/fava-dashboards/blob/main/CHANGELOG.md";
> +    changelog = "https://github.com/andreasgerstmayr/fava-dashboards/blob/${finalAttrs.src.tag}/CHANGELOG.md";

Why?

It links to https://github.com/andreasgerstmayr/fava-dashboards/blob/v2.0.0b2/CHANGELOG.md which is perfect.
