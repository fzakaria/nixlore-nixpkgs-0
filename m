From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{autopage,python-openstackclient}: fixes (including python 3.14)
Date: Thu, 05 Feb 2026 14:04:37 +0000
Message-ID: <486641.rc2769355926@nixpkgs.nixlore.dev>
In-Reply-To: <486641.patch.d028e96c6679@nixpkgs.nixlore.dev>
References: <486641@nixpkgs.nixlore.dev> <486641.patch.d028e96c6679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486641#discussion_r2769355926
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
> @@ -107,8 +111,9 @@ buildPythonPackage rec {
>    meta = {
>      description = "OpenStack Command-line Client";
>      mainProgram = "openstack";
> -    homepage = "https://github.com/openstack/python-openstackclient";
> +    homepage = "https://opendev.org/openstack/python-openstackclient";

Using github as homepage was a bad idea from the beginning

I think we should set the Documentation directly 😄 

```suggestion
    homepage = "https://docs.openstack.org/python-openstackclient/latest/";
```
