From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Wed, 22 Oct 2025 05:43:56 +0000
Message-ID: <454358.rc2450498317@nixpkgs.nixlore.dev>
In-Reply-To: <454358.rc2449994427@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.rc2449994427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2450498317
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -325,7 +325,9 @@
>  
>  - `services.dnscrypt-proxy2` was renamed to `services.dnscrypt-proxy` to match the package name. The systemd service is now also `dnscrypt-proxy`, but the old name is still provided as an alias for backwards compatibility.
>  
> -- `services.dnscrypt-proxy` gains a `package` option to specify dnscrypt-proxy package to use.

nope, I wanted to unite all `MODULE got a package option` entries (there's also a window manager-related PR of mine with that same change, so i want it to be there too)
