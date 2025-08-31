From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: split secret provisioning into separate package
Date: Sun, 31 Aug 2025 15:54:14 +0000
Message-ID: <438921.rc2312523510@nixpkgs.nixlore.dev>
In-Reply-To: <438921.patch.709086b5e9cc@nixpkgs.nixlore.dev>
References: <438921@nixpkgs.nixlore.dev> <438921.patch.709086b5e9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438921#discussion_r2312523510
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidmWithSecretProvisioning/package.nix b/pkgs/by-name/ka/kanidmWithSecretProvisioning/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +# Please report any provisioning-related errors to
> +# https://github.com/oddlama/kanidm-provision/issues/ instead.
> +{
> +  kanidm,
> +  lib,
> +  nixosTests,
> +}:
> +kanidm.overrideAttrs (old: {

As per #421201, introducing new usages of `.overrideAttrs` within `nixpkgs` is probably a bad idea.
