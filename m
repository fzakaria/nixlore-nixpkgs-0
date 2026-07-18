From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msnap: init at 0.6.1
Date: Sat, 18 Jul 2026 21:57:31 +0000
Message-ID: <543252.rc3609267042@nixpkgs.nixlore.dev>
In-Reply-To: <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
References: <543252@nixpkgs.nixlore.dev> <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543252#discussion_r3609267042
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msnap/package.nix b/pkgs/by-name/ms/msnap/package.nix
> @@ -0,0 +1,95 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  makeBinaryWrapper,

Is there a reason why this should be a binary instead of another shell wrapper?  If the intended use is in script form anyway, shouldn't we just leave it that way (i.e. ise `makeWrapper` instead)?
