From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_josm:_19412_=E2=86=92_19423?=
Date: Thu, 17 Jul 2025 11:22:01 +0000
Message-ID: <426042.rc2213073915@nixpkgs.nixlore.dev>
In-Reply-To: <426042.patch.555276456e85@nixpkgs.nixlore.dev>
References: <426042@nixpkgs.nixlore.dev> <426042.patch.555276456e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426042#discussion_r2213073915
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
> @@ -72,6 +72,7 @@ stdenv.mkDerivation {
>      maintainers = with lib.maintainers; [
>        rycee
>        sikmir
> +      starsep

Two commits would be better here:
* `josm: 19412 → 19423`
* `josm: add starsep to maintainers`
