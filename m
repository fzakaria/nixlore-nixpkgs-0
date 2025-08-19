From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 09:41:40 +0000
Message-ID: <434823.rc2284713123@nixpkgs.nixlore.dev>
In-Reply-To: <434823@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2284713123
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  fetchFromGitHub,
> +  qt6,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rtklib-explorer";
> +  version = "2.5.0";
> +  src = fetchFromGitHub {

```suggestion

  src = fetchFromGitHub {
```
