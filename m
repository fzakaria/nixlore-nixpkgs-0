From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{autopage,python-openstackclient}: fixes (including python 3.14)
Date: Thu, 05 Feb 2026 15:19:43 +0000
Message-ID: <486641.rc2769720722@nixpkgs.nixlore.dev>
In-Reply-To: <486641.rc2769355926@nixpkgs.nixlore.dev>
References: <486641@nixpkgs.nixlore.dev> <486641.rc2769355926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486641#discussion_r2769720722
X-GitHub-Login: SuperSandro2000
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

But we have a downloadPage link now. That will suffice.
