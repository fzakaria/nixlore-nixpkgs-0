From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Wed, 27 May 2026 02:21:20 +0000
Message-ID: <492722.rc3308035136@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3297080038@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3297080038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3308035136
X-GitHub-Login: jian-lin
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

Thanks for the info.  I can confirm the [guix official manual][1] only mentions ci and bordeaux.

[1]: https://codeberg.org/guix/guix/src/commit/17960b2313958194688626bd89e1c904ba612855/doc/guix.texi#L19-L22
