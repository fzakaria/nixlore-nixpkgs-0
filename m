From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/i2pd: refactor with freeformed submodule (RFC42) (copied)
Date: Fri, 23 Jan 2026 01:53:26 +0000
Message-ID: <482771.rc2719287858@nixpkgs.nixlore.dev>
In-Reply-To: <482771.patch.1f4760442b16@nixpkgs.nixlore.dev>
References: <482771@nixpkgs.nixlore.dev> <482771.patch.1f4760442b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482771#discussion_r2719287858
X-GitHub-Login: doronbehar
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

@N4CH723HR3R I'd recommend not to use `@` GitHub handles when writing commits in a large and widely used and forked repository such as Nixpkgs. Whenever someone will cherry-pick this commit you will get an email notification for that and it will probably be confusing and distracting.
