From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Mon, 17 Aug 2026 18:37:04 +0000
Message-ID: <553381.rc3797881580@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3797881580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +python3.pkgs.buildPythonApplication (finalAttrs: {
> +  pname = "kirocrew";
> +  version = "0.2.0";
> +
> +  # Use the pre-built wheel from GitHub releases which includes the dashboard
> +  # Building from source requires Node.js to build the dashboard. Upstream does
> +  # not publish to PyPI, so the release asset is the only available source.

We have many packages that build such a dashboard separately, so I do not see this as a blocker.
