From: "arthuraa" <arthuraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.deriving: enable for Rocq 9.2
Date: Fri, 25 Sep 2026 18:37:28 +0000
Message-ID: <566692.rc4107548906@nixpkgs.nixlore.dev>
In-Reply-To: <566692.rc4102753523@nixpkgs.nixlore.dev>
References: <566692@nixpkgs.nixlore.dev> <566692.rc4102753523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566692#discussion_r4107548906
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/deriving/default.nix b/pkgs/development/rocq-modules/deriving/default.nix
> @@ -26,10 +26,7 @@ mkCoqDerivation {
>      lib.switch
>        [ coq.coq-version ssreflect.version ]
>        [
> -        (case (range "8.17" "9.1") (range "2.0.0" "2.5.0") "0.2.3")
> -        (case (range "8.17" "9.1") (range "2.0.0" "2.5.0") "0.2.2")
> -        (case (range "8.17" "9.0") (range "2.0.0" "2.3.0") "0.2.1")
> -        (case (range "8.17" "8.20") (range "2.0.0" "2.2.0") "0.2.0")
> +        (case (range "8.17" "9.2") (range "2.0.0" "2.6.0") "0.2.3")

Hm, what exactly would the lines document? Which versions of Rocq and MathComp are known to work with a given version of deriving?
