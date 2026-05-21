From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniwm: init at 0.4.7.4
Date: Thu, 21 May 2026 19:55:25 +0000
Message-ID: <515530.rc3283942289@nixpkgs.nixlore.dev>
In-Reply-To: <515530.rc3283874993@nixpkgs.nixlore.dev>
References: <515530@nixpkgs.nixlore.dev> <515530.rc3283874993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515530#discussion_r3283942289
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "OmniWM";
> +  version = "0.4.7.4";
> +
> +  src = fetchurl {

Controversial, see https://github.com/NixOS/nixpkgs/issues/498552
