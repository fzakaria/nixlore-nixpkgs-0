From: "JesusMtnez" <JesusMtnez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek-todo: 2.0.14 -> 2.0.26
Date: Thu, 30 Jul 2026 04:02:08 +0000
Message-ID: <546160.rc3679862032@nixpkgs.nixlore.dev>
In-Reply-To: <546160.rc3676253114@nixpkgs.nixlore.dev>
References: <546160@nixpkgs.nixlore.dev> <546160.rc3676253114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546160#discussion_r3679862032
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-todo/package.nix b/pkgs/by-name/sl/sleek-todo/package.nix
> @@ -30,6 +41,8 @@ let
>      mainProgram = "sleek-todo";
>      platforms = [
>        "x86_64-linux"
> +      "aarch64-linux"
> +      "aarch64-darwin"
>      ];
>    };
>    appimageContents = appimageTools.extract { inherit pname version src; };

Addressed
