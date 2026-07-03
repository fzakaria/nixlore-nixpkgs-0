From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unrar-wrapper: migrate to pyproject, enable __structuredAttrs, enable tests
Date: Fri, 03 Jul 2026 12:11:54 +0000
Message-ID: <535288.rc3519759054@nixpkgs.nixlore.dev>
In-Reply-To: <535288.rc3478319624@nixpkgs.nixlore.dev>
References: <535288@nixpkgs.nixlore.dev> <535288.rc3478319624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535288#discussion_r3519759054
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unrar-wrapper/package.nix b/pkgs/by-name/un/unrar-wrapper/package.nix
> @@ -17,6 +19,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      sha256 = "sha256-HjrUif8MrbtLjRQMAPZ/Y2o43rGSDj0HHY4fZQfKz5w=";

I think these hash modernizations could better be done with automation, as it doesn't cause rebuilds and there are a lot of occurrences (773 matches for `sha256 =` in `pkgs/development/python-modules` alone.
I will try to build something for that soonish when i have more free time.
