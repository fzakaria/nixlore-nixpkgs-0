From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multi-scrobbler: 0.16.5 -> 0.20.3, new maintainer
Date: Tue, 17 Nov 2026 22:29:18 +0000
Message-ID: <574753.rc4606648271@nixpkgs.nixlore.dev>
In-Reply-To: <574753.patch.3e62e82804cf@nixpkgs.nixlore.dev>
References: <574753@nixpkgs.nixlore.dev> <574753.patch.3e62e82804cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574753#discussion_r4606648271
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -285,6 +285,8 @@
>  
>  - `hostapd` was upgraded to version 2.12+, which moves move supported, basic, and beacon transmission rate configuration to be at BSS level instead of per-radio for all BSSs. Refer to the [upstream example config](https://git.w1.fi/cgit/hostap/plain/hostapd/hostapd.conf) for details.
>  
> +- `multi-scrobbler` has been updated from 0.16.5 to 0.20.0. The new release migrates its database on startup and cannot be downgraded after that migration; back up the database before upgrading if you may need to return to an older release. See the [0.20.0 release notes](https://github.com/FoxxMD/multi-scrobbler/releases/tag/0.20.0).

Breaking changes are restricted at the moment. (#567567)
