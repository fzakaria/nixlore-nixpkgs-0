From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.icalendar: build offline documentation
Date: Sat, 25 Oct 2025 13:13:39 +0000
Message-ID: <449545.rc2462785954@nixpkgs.nixlore.dev>
In-Reply-To: <449545.patch.1bb0ec5adcf4@nixpkgs.nixlore.dev>
References: <449545@nixpkgs.nixlore.dev> <449545.patch.1bb0ec5adcf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449545#discussion_r2462785954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
> @@ -42,6 +49,9 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      hypothesis
>      pytestCheckHook
> +    sphinxHook

Those should be in nativeBuildInputs, otherwise not running tests would stop building the documentation
