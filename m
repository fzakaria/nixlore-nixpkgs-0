From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfaview: add xcb-util-cursor dependency
Date: Tue, 29 Jul 2025 13:41:32 +0000
Message-ID: <429348.rc2239876498@nixpkgs.nixlore.dev>
In-Reply-To: <429348.rc2239864553@nixpkgs.nixlore.dev>
References: <429348@nixpkgs.nixlore.dev> <429348.rc2239864553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429348#discussion_r2239876498
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
> @@ -21,6 +21,7 @@
>    libgbm,
>    openssl,
>    systemd,
> +  xcb-util-cursor,

The build-warning is gone, as soon as I add it as dependency.
I'm unsure, as this is effectively a repackage of a binary from a deb file;
I do not need `xcb-util-cursor` during build, but only during runtime.

Do I need to add it to `buildInputs` nevertheless?
