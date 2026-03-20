From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] davmail: Revert "fix: temp zulu davmail"
Date: Fri, 20 Mar 2026 09:39:16 +0000
Message-ID: <501349.rc2964809243@nixpkgs.nixlore.dev>
In-Reply-To: <501349.rc2962920954@nixpkgs.nixlore.dev>
References: <501349@nixpkgs.nixlore.dev> <501349.rc2962920954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501349#discussion_r2964809243
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
> @@ -80,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Java application which presents a Microsoft Exchange server as local CALDAV, IMAP and SMTP servers";
>      homepage = "https://davmail.sourceforge.net/";
>      license = lib.licenses.gpl2Plus;
> -    maintainers = with lib.maintainers; [ peterhoeg ];
> +    maintainers = with lib.maintainers; [
> +      peterhoeg
> +      doronbehar
> +    ];

> I can see you've made changes before to this package, looking at Git history. I understand now.
> 
> I'm also happy to be added as a maintainer, given the changes I've made to this package too, but I can do that in a follow-up PR.

Also, I want to join the maintenance of it especially after the experience of https://github.com/NixOS/nixpkgs/pull/464406 , where that PR took way too long while the package was outdated for a long time.
