From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty buildInputs assignments
Date: Mon, 20 Apr 2026 17:30:54 +0000
Message-ID: <511766.rc3112517810@nixpkgs.nixlore.dev>
In-Reply-To: <511766@nixpkgs.nixlore.dev>
References: <511766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511766#discussion_r3112517810
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/breeze-grub/default.nix b/pkgs/kde/plasma/breeze-grub/default.nix
> @@ -3,8 +3,6 @@ mkKdeDerivation {
>    pname = "breeze-grub";
>  
>    # doesn't actually use cmake or anything
> -  nativeBuildInputs = [ ];
> -  buildInputs = [ ];

Apparently this does something

https://github.com/user-attachments/assets/e885118d-68a8-4471-8cba-1392b6ca071f

(sorry for the green, I think you get the gist)
