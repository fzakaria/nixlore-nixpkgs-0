From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blesh: build from source
Date: Wed, 10 Jun 2026 14:49:49 +0000
Message-ID: <530376.rc3389292001@nixpkgs.nixlore.dev>
In-Reply-To: <530376.patch.946ec48ea11b@nixpkgs.nixlore.dev>
References: <530376@nixpkgs.nixlore.dev> <530376.patch.946ec48ea11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530376#discussion_r3389292001
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
> @@ -54,17 +68,28 @@ stdenvNoCC.mkDerivation {
> [...]
>    meta = {
>      homepage = "https://github.com/akinomyoga/ble.sh";
>      description = "Bash Line Editor -- a full-featured line editor written in pure Bash";
>      mainProgram = "blesh-share";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [
>        aiotter
> +      hibiday

Please remove this as well.
