From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.nixpkgs-plugin-update: init from maintainer script
Date: Tue, 21 Oct 2025 10:29:31 +0000
Message-ID: <453943.rc2447633342@nixpkgs.nixlore.dev>
In-Reply-To: <453943.patch.00c40f106941@nixpkgs.nixlore.dev>
References: <453943@nixpkgs.nixlore.dev> <453943.patch.00c40f106941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453943#discussion_r2447633342
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/pyproject.toml b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/pyproject.toml
> @@ -0,0 +1,20 @@
> +[project]
> +name = "nixpkgs-plugin-update"

The new name can (and will be) confused with the name of the rewrite of pluginupdate.py (nixpkgs-plugins-updater), let's stick to the old one
https://github.com/NixOS/nixpkgs/pull/380691
