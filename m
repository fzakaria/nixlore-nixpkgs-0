From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yggdrasil: refactor
Date: Sat, 03 Jan 2026 17:44:00 +0000
Message-ID: <444604.r3624470576@nixpkgs.nixlore.dev>
In-Reply-To: <444604@nixpkgs.nixlore.dev>
References: <444604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444604#pullrequestreview-3624470576
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I verified this actually did migrate my old keys.

It kept `/var/lib/yggdrasil/keys.json`, migrated it to `/var/lib/yggdrasil/private.pem`, and left the old file around. On subsequent restarts, it skipped the migration, as `/var/lib/yggdrasil/private.pem` was already present, so this now works as expected. Thanks!

Reviewed-by: flokli <flokli@users.noreply.github.com>
