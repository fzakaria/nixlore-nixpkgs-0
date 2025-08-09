From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: 0.49.0 -> 0.54.0 + split up + relicense
Date: Sat, 09 Aug 2025 11:44:46 +0000
Message-ID: <431976.rc2264679260@nixpkgs.nixlore.dev>
In-Reply-To: <431976@nixpkgs.nixlore.dev>
References: <431976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431976#discussion_r2264679260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -59,6 +59,8 @@
>  
>  - `telegram-desktop` packages now uses `Telegram` for its binary. The previous name was `telegram-desktop`. This is due to [an upstream decision](https://github.com/telegramdesktop/tdesktop/commit/56ff5808a3d766f892bc3c3305afb106b629ef6f) to make the name consistent with other platforms.
>  
> +- `netbird-management` & `netbird-signal` packages got split out of `netbird` due to relicensing of server components to AGPLv3 with version `0.53.0`,

Shouldn't this be in the NixOS changelog?
