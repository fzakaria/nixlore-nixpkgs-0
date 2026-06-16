From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202602 -> 202605
Date: Tue, 16 Jun 2026 16:11:16 +0000
Message-ID: <532363.rc3422292142@nixpkgs.nixlore.dev>
In-Reply-To: <532363.patch.0b5b462ba09e@nixpkgs.nixlore.dev>
References: <532363@nixpkgs.nixlore.dev> <532363.patch.0b5b462ba09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532363#discussion_r3422292142
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -33,27 +32,22 @@ in
> [...]
> -      # pass targetPrefix as an env var
> -      (fetchpatch {
> -        url = "https://src.fedoraproject.org/rpms/edk2/raw/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/0021-Tweak-the-tools_def-to-support-cross-compiling.patch";
> -        hash = "sha256-E1/fiFNVx0aB1kOej2DJ2DlBIs9tAAcxoedym2Zhjxw=";
> -      })
> -
> +      ./Tweak-the-tools_def-to-support-cross-compiling.patch
>        ./fix-cross-compilation-antlr-dlg.patch

Fedora no longer has this patch. I recreated it on the updated file and vendored.
