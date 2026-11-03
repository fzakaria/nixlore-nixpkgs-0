From: "xeals" <xeals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinta: segfault on startup
Date: Tue, 03 Nov 2026 09:52:58 +0000
Message-ID: <581132.c6600476494@nixpkgs.nixlore.dev>
In-Reply-To: <581132@nixpkgs.nixlore.dev>
References: <581132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581132#issuecomment-6600476494
X-GitHub-Login: xeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My coredump is in the other direction, but I segfault at the same point (`g_type_check_instance_is_fundamentally_a (libgobject-2.0.so.0 + 0x3f76e)` coming from a signal handler) when selecting the text tool. I'm using GNOME.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/r1nbrkbhf7ii6d59kixkfjlm38cvj2yc-source`  (pinned at `8c8bd893cc6d99b7c008783ee68ece4fec55c321`)
