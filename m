From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniwm: init at 0.4.7.4
Date: Thu, 21 May 2026 19:42:50 +0000
Message-ID: <515530.rc3283874993@nixpkgs.nixlore.dev>
In-Reply-To: <515530.r4340058207@nixpkgs.nixlore.dev>
References: <515530@nixpkgs.nixlore.dev> <515530.r4340058207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515530#discussion_r3283874993
X-GitHub-Login: pancaek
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

note the comment from fetchzip (emphasis mine), it may be more suitable although I am not fully certain if it applies here

> \# This function downloads and unpacks an archive file, such as a zip
> \# or tar file. This is primarily useful for **dynamically generated
> \# archives, such as GitHub's /archive URLs**, where the unpacked content
> \# of the zip file doesn't change, but the zip file itself may
> \# (e.g. due to minor changes in the compression algorithm, or changes
> \# in timestamps).
