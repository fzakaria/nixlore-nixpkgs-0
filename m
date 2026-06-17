From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.blinkstick: migrate to pyproject
Date: Wed, 17 Jun 2026 22:50:38 +0000
Message-ID: <528791.rc3431924219@nixpkgs.nixlore.dev>
In-Reply-To: <528791.patch.f005f4d5e737@nixpkgs.nixlore.dev>
References: <528791@nixpkgs.nixlore.dev> <528791.patch.f005f4d5e737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528791#discussion_r3431924219
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blinkstick/default.nix b/pkgs/development/python-modules/blinkstick/default.nix
> @@ -2,13 +2,16 @@
> [...]
>    fetchFromGitHub,
> +  setuptools,
>    pyusb,
>  }:
>  
>  buildPythonPackage {
>    pname = "blinkstick";
>    version = "unstable-2023-05-04";

```suggestion
  version = "1.2.0-unstable-2023-05-04";
```
