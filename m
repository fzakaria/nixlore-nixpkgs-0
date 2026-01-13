From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Tue, 13 Jan 2026 10:20:38 +0000
Message-ID: <462254.rc2685759046@nixpkgs.nixlore.dev>
In-Reply-To: <462254.rc2684400512@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev> <462254.rc2684400512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#discussion_r2685759046
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -75,8 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      homepage = "https://github.com/helge17/tuxguitar";
>      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> -    license = lib.licenses.lgpl2;
> +    license = lib.licenses.lgpl2Plus;

I'd prefer to treat only the GitHub source, and there it actually seems like lgpl2.1 plus (from ChatGPT):

https://github.com/user-attachments/assets/9cf30885-61c5-44c5-a4e5-e1780e83f90b
