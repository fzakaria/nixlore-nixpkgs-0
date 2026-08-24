From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Nushell updates
Date: Mon, 24 Aug 2026 16:34:51 +0000
Message-ID: <556007.rc3845478958@nixpkgs.nixlore.dev>
In-Reply-To: <556007.patch.c132f4a0b426@nixpkgs.nixlore.dev>
References: <556007@nixpkgs.nixlore.dev> <556007.patch.c132f4a0b426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556007#discussion_r3845478958
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/plugins/default.nix b/pkgs/by-name/nu/nushell/plugins/default.nix
> @@ -3,7 +3,7 @@
>    dbus,

```suggestion
  dbus,
  config,
  lib,
```
