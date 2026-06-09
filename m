From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 2.5.5 -> 3.1.1
Date: Tue, 09 Jun 2026 11:29:04 +0000
Message-ID: <523828.rc3380216357@nixpkgs.nixlore.dev>
In-Reply-To: <523828.rc3375714112@nixpkgs.nixlore.dev>
References: <523828@nixpkgs.nixlore.dev> <523828.rc3375714112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523828#discussion_r3380216357
X-GitHub-Login: StarGate01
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

Interesting. Did you test starting from a fresh cache and going though the initial QR-code linking process? I think that one actually loads the the website, at least for me this step only displayed a blank page without that package.
