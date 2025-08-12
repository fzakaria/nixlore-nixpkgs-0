From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Tue, 12 Aug 2025 13:55:06 +0000
Message-ID: <431307.rc2269939033@nixpkgs.nixlore.dev>
In-Reply-To: <431307.patch.05f54c4d89a3@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.patch.05f54c4d89a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2269939033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
> @@ -95,34 +98,21 @@ stdenv.mkDerivation {
> [...]
> -          "Applications/flameshot.app/Contents/MacOS/flameshot"
> -        else
> -          "bin/flameshot";
> -    in
> -    ''
> -      wrapProgram $out/${binary} \
> -        ${lib.optionalString enableWlrSupport "--prefix PATH : ${lib.makeBinPath [ grim ]}"} \
> -        ''${qtWrapperArgs[@]}

I think we need to keep this for GTK based desktops like Gnome.
