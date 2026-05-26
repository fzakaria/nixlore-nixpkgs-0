From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Tue, 26 May 2026 16:08:05 +0000
Message-ID: <492722.rc3305174004@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3297080038@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3297080038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3305174004
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -141,17 +141,15 @@ in
> [...]
>        urls = lib.mkOption {
>          type = with lib.types; listOf str;
> -        default = [
> +        # defaults are set in `config` for consistent priority
> +        defaultText = [
>            "https://ci.guix.gnu.org"
>            "https://bordeaux.guix.gnu.org"
> -          "https://berlin.guix.gnu.org"

only Ruther's word (https://github.com/NixOS/nixpkgs/pull/492722#discussion_r2836086910) and the fact that it can't be accessed with HTTPS enforcement (at least in browser)
