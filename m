From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.20.3 -> 1.20.4
Date: Wed, 08 Apr 2026 17:13:41 +0000
Message-ID: <507985.rc3052994189@nixpkgs.nixlore.dev>
In-Reply-To: <507985.rc3052693617@nixpkgs.nixlore.dev>
References: <507985@nixpkgs.nixlore.dev> <507985.rc3052693617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507985#discussion_r3052994189
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -32,9 +33,20 @@
> [...]
> +  # Update this revision when updating this package, found in https://github.com/flatpak/xdg-desktop-portal/blob/master/subprojects/libglnx.wrap
> +  libglnxSrc = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "libglnx";
> +    rev = "ccea836b799256420788c463a638ded0636b1632";
> +    hash = "sha256-H8Bg9QCSkt/aBOaHLyHYC2ei6OU7UpcLq8zLurkYOuA=";
> +    fetchSubmodules = false;

The semantics aren't identical anyway so I wouldn't worry about trying to 1:1 match.
