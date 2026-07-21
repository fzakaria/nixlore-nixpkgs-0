From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jwtcat: init at 0-unstable-2022-10-15
Date: Tue, 21 Jul 2026 15:21:24 +0000
Message-ID: <498143.rc3623401116@nixpkgs.nixlore.dev>
In-Reply-To: <498143.patch.58a2e2f971cf@nixpkgs.nixlore.dev>
References: <498143@nixpkgs.nixlore.dev> <498143.patch.58a2e2f971cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498143#discussion_r3623401116
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwtcat/package.nix b/pkgs/by-name/jw/jwtcat/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "jwtcat";
> +  version = "0-unstable-2022-10-15";
> +  pyproject = false;
> +

```suggestion

  __structuredAttrs = true;

```
Required for new packages
