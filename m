From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.49.0 -> 0.54.0 + split up + relicense
Date: Mon, 11 Aug 2025 16:14:08 +0000
Message-ID: <431976.rc2267298810@nixpkgs.nixlore.dev>
In-Reply-To: <431976.rc2264679260@nixpkgs.nixlore.dev>
References: <431976@nixpkgs.nixlore.dev> <431976.rc2264679260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431976#discussion_r2267298810
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -59,6 +59,8 @@
>  
>  - `telegram-desktop` packages now uses `Telegram` for its binary. The previous name was `telegram-desktop`. This is due to [an upstream decision](https://github.com/telegramdesktop/tdesktop/commit/56ff5808a3d766f892bc3c3305afb106b629ef6f) to make the name consistent with other platforms.
>  
> +- `netbird-management` & `netbird-signal` packages got split out of `netbird` due to relicensing of server components to AGPLv3 with version `0.53.0`,

got the answer on Matrix, there are 2 changelogs at `/doc/` and `/nixos/doc/`
