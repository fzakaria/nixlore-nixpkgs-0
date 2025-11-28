From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vte:_0.82.1_=E2=86=92_0.82.2?=
Date: Fri, 28 Nov 2025 00:45:36 +0000
Message-ID: <465778.rc2570211580@nixpkgs.nixlore.dev>
In-Reply-To: <465778.patch.356c0281e7a7@nixpkgs.nixlore.dev>
References: <465778@nixpkgs.nixlore.dev> <465778.patch.356c0281e7a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465778#discussion_r2570211580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
> @@ -62,23 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      })
>  
> -    # Skip test depending on gdk when building without gtk3 and gtk4
> -    (fetchpatch {
> -      url = "https://github.com/GNOME/vte/commit/f946e5bacf97305453d731c507885c52d4c34171.patch";
> -      hash = "sha256-axi16Fpt4d32akFYeAR+SuUIwzRhjhK2oHp/yAXVRgk=";
> -    })
>      # https://gitlab.gnome.org/GNOME/vte/-/merge_requests/11

I hope this is in the next release ...
