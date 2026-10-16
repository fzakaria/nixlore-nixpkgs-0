From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Fri, 16 Oct 2026 07:48:05 +0000
Message-ID: <544993.rc4292116419@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc4274665575@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc4274665575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4292116419
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      exec = "rocqide";
> +      icon = "coq";

I also don't see icons in my setup (i3), but I recall having seen the CoqIDE icon in an XFCE menu in the past, so let's indeed reproduce this solution.
