From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: 1.12.6 -> 1.12.7
Date: Wed, 07 Jan 2026 18:58:58 +0000
Message-ID: <472977.rc2669725299@nixpkgs.nixlore.dev>
In-Reply-To: <472977.rc2637897425@nixpkgs.nixlore.dev>
References: <472977@nixpkgs.nixlore.dev> <472977.rc2637897425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472977#discussion_r2669725299
X-GitHub-Login: SuperSandro2000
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

Please do not mark comments in conversations as resolved but the entire conversation.
