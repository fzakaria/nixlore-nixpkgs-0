From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Tue, 04 Aug 2026 16:55:40 +0000
Message-ID: <544993.rc3714543636@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3686236500@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3686236500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r3714543636
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    ln -s ${rocqide-server}/bin/rocqidetop $out/bin/coqidetop
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "rocqide";
> +      exec = "rocqide";
> +      icon = "rocq";

The RocqIDE build puts the icon in `$out/share/coq/coq.png`, I changed the icon to `coq` instead of `rocq` but I am a bit unsure if it is the correct thing to put since I didn't quite fully get how the `icon` field is used in "regular desktop environments".
