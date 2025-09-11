From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Thu, 11 Sep 2025 23:35:33 +0000
Message-ID: <442049.rc2342579449@nixpkgs.nixlore.dev>
In-Reply-To: <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev> <442049.patch.87363e629ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#discussion_r2342579449
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiomatch/package.nix b/pkgs/by-name/au/audiomatch/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  chromaprint,
> +  fetchurl,
> +  python313Packages

Packages are expected to follow a specific format style, as discussed in [this](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#formatting) section (it also tells you how to run the formatter locally). In your case, an issue lies in this line:
```suggestion
  python313Packages,
```
