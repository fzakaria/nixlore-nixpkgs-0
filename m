From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-settings: add missing runtime dependencies
Date: Wed, 23 Sep 2026 00:53:59 +0000
Message-ID: <566039.rc4078057791@nixpkgs.nixlore.dev>
In-Reply-To: <566039.patch.4457753383c5@nixpkgs.nixlore.dev>
References: <566039@nixpkgs.nixlore.dev> <566039.patch.4457753383c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566039#discussion_r4078057791
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix

```suggestion
      --set-default X11_EXTRA_RULES_XML ${xkeyboard_config}/share/X11/xkb/rules/base.extras.xml
```
Look at: https://docs.rs/xkb-data/0.2.2/xkb_data/fn.extra_keyboard_layouts.html
This changes need to also happen to the greeter package
