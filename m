From: "theverygaming" <theverygaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satdump: 1.2.2 -> 2.0.0-unstable-2026-08-17
Date: Wed, 02 Sep 2026 23:44:44 +0000
Message-ID: <554751.rc3919721725@nixpkgs.nixlore.dev>
In-Reply-To: <554751.patch.412cec5da2ed@nixpkgs.nixlore.dev>
References: <554751@nixpkgs.nixlore.dev> <554751.patch.412cec5da2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554751#discussion_r3919721725
X-GitHub-Login: theverygaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
> @@ -79,11 +68,15 @@ stdenv.mkDerivation (finalAttrs: {
>      jemalloc
>      volk
>      nng
> +    dbus

As far as I can see, `dbus` is a GUI-only dependency: https://github.com/SatDump/SatDump/blob/96b71ca366c47c34b7855593d219f08364feca63/README.md?plain=1#L144 - please move it to the GUI dependencies
