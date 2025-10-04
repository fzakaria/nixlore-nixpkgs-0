From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] civicrm: init at 6.7.0
Date: Sat, 04 Oct 2025 21:07:05 +0000
Message-ID: <448618.rc2404169181@nixpkgs.nixlore.dev>
In-Reply-To: <448618.patch.ad9ff77e931e@nixpkgs.nixlore.dev>
References: <448618@nixpkgs.nixlore.dev> <448618.patch.ad9ff77e931e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448618#discussion_r2404169181
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "civicrm-standalone";

```suggestion
  pname = "civicrm-standalone";
```
