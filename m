From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmylua-ls: init at 0.10.0
Date: Tue, 05 Aug 2025 21:59:46 +0000
Message-ID: <431263.rc2255432051@nixpkgs.nixlore.dev>
In-Reply-To: <431263.patch.4161d8709a43@nixpkgs.nixlore.dev>
References: <431263@nixpkgs.nixlore.dev> <431263.patch.4161d8709a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431263#discussion_r2255432051
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emmylua-ls/package.nix b/pkgs/by-name/em/emmylua-ls/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  fetchFromGitHub,
> +  lib,

```suggestion
  lib,
  fetchFromGitHub,
```
ultra nit: `lib` should be the first input.
