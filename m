From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma: add mobile
Date: Mon, 17 Nov 2025 14:48:59 +0000
Message-ID: <459790.rc2534388960@nixpkgs.nixlore.dev>
In-Reply-To: <459790.rc2534296257@nixpkgs.nixlore.dev>
References: <459790@nixpkgs.nixlore.dev> <459790.rc2534296257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459790#discussion_r2534388960
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/mobile/plasma-phonebook.nix b/pkgs/kde/mobile/plasma-phonebook.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "plasma-phonebook";
> +  version = "24.02.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "invent.kde.org";
> +    owner = "plasma-mobile";
> +    repo = finalAttrs.pname;

Thanks, fixed.
