From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joycond: unstable-2021-07-30 -> 0-unstable-2026-03-02
Date: Fri, 27 Feb 2026 17:01:03 +0000
Message-ID: <485170.rc2865302327@nixpkgs.nixlore.dev>
In-Reply-To: <485170.patch.1667f185f1d5@nixpkgs.nixlore.dev>
References: <485170@nixpkgs.nixlore.dev> <485170.patch.1667f185f1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485170#discussion_r2865302327
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joycond/package.nix b/pkgs/by-name/jo/joycond/package.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation {
>      description = "Userspace daemon to combine joy-cons from the hid-nintendo kernel driver";
>      mainProgram = "joycond";
>      license = lib.licenses.gpl3Only;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ claymorwan ];

Could you split adoption and update into separate commits?
