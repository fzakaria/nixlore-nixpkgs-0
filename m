From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtksourceview{3,4,5}: enable __structuredAttrs and strictDeps
Date: Thu, 30 Jul 2026 21:37:09 +0000
Message-ID: <538088.rc3686407437@nixpkgs.nixlore.dev>
In-Reply-To: <538088.patch.4a9faa98b09a@nixpkgs.nixlore.dev>
References: <538088@nixpkgs.nixlore.dev> <538088.patch.4a9faa98b09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538088#discussion_r3686407437
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtksourceview/3.x.nix b/pkgs/development/libraries/gtksourceview/3.x.nix
> @@ -56,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeCheckInputs = [
>      xvfb-run
>      dbus
> +    libxml2 # xmllint

Consider moving libxml2 to `nativeBuildInputs`, same reasoning as above.
