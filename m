From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-authenticator: init at 1.0.0
Date: Fri, 08 Aug 2025 18:42:25 +0000
Message-ID: <429909.c3168983814@nixpkgs.nixlore.dev>
In-Reply-To: <429909@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909#issuecomment-3168983814
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did anyone else have this?

The login works for me. However I found this upstream issue: https://github.com/tauri-apps/tauri/issues/11647

In my case the NixOS module for Gnome [already sets `GIO_EXTRA_MODULES`](https://github.com/NixOS/nixpkgs/blob/00fb6fe529082332def4dcb4e31bb66b8758c219/nixos/modules/services/desktops/gnome/glib-networking.nix#L36).
I set `GIO_EXTRA_MODULES` for this package directly now, @pbek can you check if this fixes the issue for you?
