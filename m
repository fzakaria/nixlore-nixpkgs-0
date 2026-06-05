From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {encfs, gencfsm}: drop
Date: Fri, 05 Jun 2026 16:44:19 +0000
Message-ID: <528462.rc3364057784@nixpkgs.nixlore.dev>
In-Reply-To: <528462.rc3363939319@nixpkgs.nixlore.dev>
References: <528462@nixpkgs.nixlore.dev> <528462.rc3363939319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528462#discussion_r3364057784
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-vault/default.nix b/pkgs/kde/plasma/plasma-vault/default.nix
> @@ -15,8 +13,6 @@ mkKdeDerivation {
>    patches = [
>      (replaceVars ./hardcode-paths.patch {

fair assumption, although it looks like ~~encfs-cli was actually unused lol~~ nvm it was named ctl 🫠 . Fixed
