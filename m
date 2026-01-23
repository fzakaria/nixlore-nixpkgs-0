From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: refactor with freeformed submodule (RFC42) (copied)
Date: Fri, 23 Jan 2026 02:43:24 +0000
Message-ID: <482771.rc2719373015@nixpkgs.nixlore.dev>
In-Reply-To: <482771.rc2719287858@nixpkgs.nixlore.dev>
References: <482771@nixpkgs.nixlore.dev> <482771.rc2719287858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482771#discussion_r2719373015
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -51,6 +51,13 @@ let
>    };
>  in
>  {
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [
> +      N4CH723HR3R
> +      one-d-wide

oh ok i didnt know that
