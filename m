From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meta-package-manager: init at 8.3.1
Date: Fri, 03 Apr 2026 08:42:17 +0000
Message-ID: <506145.rc3032025527@nixpkgs.nixlore.dev>
In-Reply-To: <506145.patch.81c4f0b0eec8@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev> <506145.patch.81c4f0b0eec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145#discussion_r3032025527
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meta-package-manager/package.nix b/pkgs/by-name/me/meta-package-manager/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchPypi,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

Use `finalAttrs`.
