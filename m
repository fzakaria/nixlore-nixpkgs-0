From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavezofphear: init at 0.6.2
Date: Tue, 30 Dec 2025 00:20:27 +0000
Message-ID: <446633.rc2651980760@nixpkgs.nixlore.dev>
In-Reply-To: <446633.patch.a04d83bdbea9@nixpkgs.nixlore.dev>
References: <446633@nixpkgs.nixlore.dev> <446633.patch.a04d83bdbea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446633#discussion_r2651980760
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavezofphear/package.nix b/pkgs/by-name/ca/cavezofphear/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchgit,

```suggestion
  fetchFromGitHub,
```
