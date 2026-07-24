From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coqPackages.mathcomp-word:_3.4_=E2=86=92_3.5?=
Date: Fri, 24 Jul 2026 07:00:28 +0000
Message-ID: <544910.rc3643536860@nixpkgs.nixlore.dev>
In-Reply-To: <544910.rc3643319237@nixpkgs.nixlore.dev>
References: <544910@nixpkgs.nixlore.dev> <544910.rc3643319237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544910#discussion_r3643536860
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-word/default.nix b/pkgs/development/coq-modules/mathcomp-word/default.nix
> @@ -72,7 +73,7 @@ mkCoqDerivation {
>      lib.switch
>        [ coq.coq-version mathcomp.version ]
>        [
> -        (case (range "8.16" "9.1") (isGe "2.0") "3.4")
> +        (case (range "8.16" "9.1") (isGe "2.0") "3.5")

Also, do you know why there are no mathcomp docker images for Rocq 9.2?
