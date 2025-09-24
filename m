From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Wed, 24 Sep 2025 09:08:26 +0000
Message-ID: <444603.rc2375117271@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2375117271
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
> @@ -20,21 +19,25 @@ stdenv.mkDerivation {
> [...]
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ thibaultlemaire ];
> -    platforms = platforms.linux;
> +    homepage = "https://gitlab.linphone.org/BC/public/external/decaf";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      naxdy
> +      thibaultlemaire

I am soon to leave Belledonne Communications, and I do not wish to maintain the linphone derivations any longer. (Not that I did a very good job of that)

I will remain available to provide insights into how the company organizes(ed) its projects and such, but you can remove me from that list.
