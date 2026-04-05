From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Sun, 05 Apr 2026 20:36:09 +0000
Message-ID: <504588.rc3037325294@nixpkgs.nixlore.dev>
In-Reply-To: <504588.rc3006744561@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.rc3006744561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r3037325294
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,106 @@
> +{
> +  lib,
> +  stdenv,

IMO, you should use `stdenvNoCC` instead.  It builds without it, assuming the C compiler is already pulled in by other dependencies.
