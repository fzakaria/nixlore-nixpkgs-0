From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canoe: init at 0.5.1
Date: Thu, 30 Jul 2026 00:42:23 +0000
Message-ID: <540094.rc3679038156@nixpkgs.nixlore.dev>
In-Reply-To: <540094.patch.5d9cc333bd88@nixpkgs.nixlore.dev>
References: <540094@nixpkgs.nixlore.dev> <540094.patch.5d9cc333bd88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540094#discussion_r3679038156
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canoe/package.nix b/pkgs/by-name/ca/canoe/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/wayland-sessions
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "canoe";
> +      desktopName = "Canoe 🛶";

The emoji in the name makes me a little uneasy, just because of rendering (the name is the thing that'll be rendered by the widest variety of programs).  I've never seen an emoji in a desktop file, but that's not to say it's bad.  Is this packaged elsewhere and, if so, do they do the same thing?
