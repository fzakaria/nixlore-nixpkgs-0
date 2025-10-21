From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.nixpkgs-plugin-update: init from maintainer script
Date: Tue, 21 Oct 2025 21:28:42 +0000
Message-ID: <453943.rc2449750047@nixpkgs.nixlore.dev>
In-Reply-To: <453943.rc2447633342@nixpkgs.nixlore.dev>
References: <453943@nixpkgs.nixlore.dev> <453943.rc2447633342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453943#discussion_r2449750047
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/pyproject.toml b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/pyproject.toml
> @@ -0,0 +1,20 @@
> +[project]
> +name = "nixpkgs-plugin-update"

> Can you suggest one you’d prefer that still contains `nixpkgs` in the name?

`nixpkgs-pluginupdate` is fine. This is the original name, so people already know what `pluginupdate` is (I am talking about Vim in nixpkgs maintainers). Even though it may seem that it can be confused, but missing dash is enough to distinguish them.
