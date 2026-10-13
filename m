From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.wasmcert: release 2.2.1
Date: Tue, 13 Oct 2026 06:56:43 +0000
Message-ID: <573363.rc4255615461@nixpkgs.nixlore.dev>
In-Reply-To: <573363.rc4255548907@nixpkgs.nixlore.dev>
References: <573363@nixpkgs.nixlore.dev> <573363.rc4255548907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573363#discussion_r4255615461
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/wasmcert/default.nix b/pkgs/development/rocq-modules/wasmcert/default.nix
> @@ -31,11 +31,13 @@ mkCoqDerivation {
>        [ coq.coq-version mathcomp-boot.version ]
>        [
>          (case (lib.versions.range "8.20" "9.1") (lib.versions.range "2.4" "2.5") "2.2.0")
> +        (case (lib.versions.range "9.0" "9.2") (lib.versions.range "2.4" "2.6") "2.2.1")

Indeed, it means using 2.2.0 rather than 2.2.1 on Rocq 9.0 and 9.1 (except for MC 2.6), which looks strange.
