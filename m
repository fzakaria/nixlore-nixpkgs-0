From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: 1.12.6 -> 1.12.7
Date: Sun, 21 Dec 2025 15:29:20 +0000
Message-ID: <472977.rc2637897425@nixpkgs.nixlore.dev>
In-Reply-To: <472977.patch.f453dab128be@nixpkgs.nixlore.dev>
References: <472977@nixpkgs.nixlore.dev> <472977.patch.f453dab128be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472977#discussion_r2637897425
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -23,9 +22,6 @@ let
>    inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
>    executableName = "element-desktop";
>    electron = electron_38;
> -  keytar = callPackage ./keytar {
> -    inherit electron;
> -  };

Not optional anymore????
