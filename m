From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.gnocchiclient: init at 7.2.0
Date: Thu, 04 Dec 2025 13:04:24 +0000
Message-ID: <466847.rc2589003040@nixpkgs.nixlore.dev>
In-Reply-To: <466847.rc2586991248@nixpkgs.nixlore.dev>
References: <466847@nixpkgs.nixlore.dev> <466847.rc2586991248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466847#discussion_r2589003040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
> @@ -84,6 +85,7 @@ buildPythonPackage rec {
>        python-aodhclient
>        python-barbicanclient
>        python-designateclient
> +      python-gnocchiclient

We use https://github.com/SAP-cloud-infrastructure/maia for metrics but thanks for the explanation! That makes a lot of sense now.
