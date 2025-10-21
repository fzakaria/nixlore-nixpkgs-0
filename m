From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.nixpkgs-plugin-update: init from maintainer script
Date: Tue, 21 Oct 2025 20:51:38 +0000
Message-ID: <453943.rc2449670173@nixpkgs.nixlore.dev>
In-Reply-To: <453943.rc2447633342@nixpkgs.nixlore.dev>
References: <453943@nixpkgs.nixlore.dev> <453943.rc2447633342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453943#discussion_r2449670173
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/pyproject.toml b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/pyproject.toml
> @@ -0,0 +1,20 @@
> +[project]
> +name = "nixpkgs-plugin-update"

`pluginupdate` feels like a very generic name to put in `python313Packages` for something that is Nixpkgs‐specific and not published on PyPI. Can you suggest one you’d prefer that still contains `nixpkgs` in the name? `nixpkgs-pluginupdate` doesn’t seem like it’d avoid confusion with `nixpkgs-plugins-updater`, but then I’m not sure `pluginupdate` isn’t confusable with `nixpkgs-plugin-updater` either.

Of course, this package could be dropped entirely once a replacement is added and the existing updaters using it are migrated. I did this work to unblock changes to `by-name`.
