From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-novaclient: 18.11.0 -> 18.12.0
Date: Sat, 28 Feb 2026 21:36:59 +0000
Message-ID: <495178.rc2867925075@nixpkgs.nixlore.dev>
In-Reply-To: <495178.patch.017cd20dac44@nixpkgs.nixlore.dev>
References: <495178@nixpkgs.nixlore.dev> <495178.patch.017cd20dac44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495178#discussion_r2867925075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-novaclient/default.nix b/pkgs/development/python-modules/python-novaclient/default.nix
> @@ -38,43 +59,56 @@ buildPythonPackage rec {
> [...]
>  
>    dependencies = [
> -    iso8601
>      keystoneauth1
> +    iso8601
>      oslo-i18n
>      oslo-serialization
> -    pbr

We still need that https://github.com/openstack/python-novaclient/blob/e00ed698af04e2c5b78db3516d26c79ffed9851f/novaclient/__init__.py#L15
