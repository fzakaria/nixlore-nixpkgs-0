From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: remove geph5-client-gui
Date: Sat, 24 Jan 2026 12:22:35 +0000
Message-ID: <473540.rc2724092310@nixpkgs.nixlore.dev>
In-Reply-To: <473540.rc2721046858@nixpkgs.nixlore.dev>
References: <473540@nixpkgs.nixlore.dev> <473540.rc2721046858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473540#discussion_r2724092310
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -55,6 +55,8 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
>  
>  - `services.pingvin-share` has been removed as the `pingvin-share.backend` package was broken and the project was archived upstream.
>  
> +- `geph` package's built-in GUI `geph5-client-gui` has been [removed](https://github.com/geph-official/geph5/commit/f2221fb8386312daf2cef05483ebb353ff48bdb4) by the upstream. All users who wish to continue using the GUI should install the `gephgui-wry`, which is consistent with the official release version.

> Is `gephgui-wry` available somewhere in nixpkgs?

https://github.com/NixOS/nixpkgs/pull/471304
