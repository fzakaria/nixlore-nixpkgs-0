From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {encfs, gencfsm}: drop
Date: Fri, 05 Jun 2026 16:20:57 +0000
Message-ID: <528462.rc3363939319@nixpkgs.nixlore.dev>
In-Reply-To: <528462.patch.948e656d818f@nixpkgs.nixlore.dev>
References: <528462@nixpkgs.nixlore.dev> <528462.patch.948e656d818f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528462#discussion_r3363939319
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-vault/default.nix b/pkgs/kde/plasma/plasma-vault/default.nix
> @@ -15,8 +13,6 @@ mkKdeDerivation {
>    patches = [
>      (replaceVars ./hardcode-paths.patch {

I would assume the patch would also need changing
