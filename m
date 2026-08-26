From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Wed, 26 Aug 2026 12:20:22 +0000
Message-ID: <556710.rc3862632989@nixpkgs.nixlore.dev>
In-Reply-To: <556710.patch.5eb437789ff2@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev> <556710.patch.5eb437789ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#discussion_r3862632989
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -284,6 +282,10 @@
>  
>  - `services.fail2ban` now supports systemd socket activation via `fail2ban.socket`
>  
> +- `fail2ban.socket` is now owned by a system group `fail2ban` with mode `0660` (previously owned by the `root` group and had mode `0600`).

Maybe merge this line with one one above it since `fail2ban.socket` did not exist before the release?
