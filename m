From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 2.5.5 -> 3.1.1
Date: Mon, 08 Jun 2026 20:14:24 +0000
Message-ID: <523828.rc3376074643@nixpkgs.nixlore.dev>
In-Reply-To: <523828.rc3375714112@nixpkgs.nixlore.dev>
References: <523828@nixpkgs.nixlore.dev> <523828.rc3375714112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523828#discussion_r3376074643
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
> @@ -2,57 +2,70 @@
> [...]
> -    appstream
>    ];
>  
>    buildInputs = [
> -    gtk4
>      libadwaita
>      webkitgtk_6_0
> -    glib-networking

That's interesting, because it works for me. I repackaged this application after the v3 update and just started with an empty derivation. I've been using it like that since I opened the PR. I just never reviewed a voice message but normal chatting works without issued for me. (I am on 26.05, maybe something changed in unsable?)
