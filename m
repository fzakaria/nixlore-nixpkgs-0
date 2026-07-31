From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtksourceview{3,4,5}: enable __structuredAttrs and strictDeps
Date: Fri, 31 Jul 2026 06:42:05 +0000
Message-ID: <538088.rc3688562213@nixpkgs.nixlore.dev>
In-Reply-To: <538088.rc3686382061@nixpkgs.nixlore.dev>
References: <538088@nixpkgs.nixlore.dev> <538088.rc3686382061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538088#discussion_r3688562213
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtksourceview/4.x.nix b/pkgs/development/libraries/gtksourceview/4.x.nix
> @@ -91,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeCheckInputs = [
>      xvfb-run
>      dbus
> +    libxml2 # xmllint

All done.
