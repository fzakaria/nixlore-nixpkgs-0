From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxinerama: resolve license todo
Date: Sun, 23 Nov 2025 03:54:53 +0000
Message-ID: <464106.rc2553753192@nixpkgs.nixlore.dev>
In-Reply-To: <464106.patch.7e68960d7ca1@nixpkgs.nixlore.dev>
References: <464106@nixpkgs.nixlore.dev> <464106.patch.7e68960d7ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464106#discussion_r2553753192
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1520,6 +1520,11 @@ lib.mapAttrs mkLicense (
>        fullName = "X11 License";
>      };
>  
> +    x11NoPermitPersons = {

Please split this into another commit
