From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: dependencies cleanup
Date: Mon, 13 Oct 2025 15:01:33 +0000
Message-ID: <451074.rc2426607348@nixpkgs.nixlore.dev>
In-Reply-To: <451074.patch.69b1583520e8@nixpkgs.nixlore.dev>
References: <451074@nixpkgs.nixlore.dev> <451074.patch.69b1583520e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451074#discussion_r2426607348
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -50,9 +47,11 @@ let
>      pyyaml # (at least for) PyrateWorkbench
>      scipy
>      shiboken6
> +    netgen-mesher

https://github.com/user-attachments/assets/08eaa47e-5f86-437e-949d-bcc7bad7d034
netgen still seems broken. We might have to pick some cmake flags from #408577.
