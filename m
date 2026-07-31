From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahk_x11: pin crystal version to crystal_1_19
Date: Fri, 31 Jul 2026 05:17:10 +0000
Message-ID: <547580.rc3688211701@nixpkgs.nixlore.dev>
In-Reply-To: <547580.patch.801111d984da@nixpkgs.nixlore.dev>
References: <547580@nixpkgs.nixlore.dev> <547580.patch.801111d984da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547580#discussion_r3688211701
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
> @@ -24,6 +24,7 @@
>  let
>    pname = "ahk_x11";
>    version = "1.0.7";
> +  crystal = crystal_1_19;

Add a comment here to link the upstream PR.
