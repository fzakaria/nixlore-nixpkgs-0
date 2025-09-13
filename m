From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigil: 2.6.0 -> 2.6.2
Date: Sat, 13 Sep 2025 04:06:31 +0000
Message-ID: <442531.r3219469691@nixpkgs.nixlore.dev>
In-Reply-To: <442531@nixpkgs.nixlore.dev>
References: <442531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442531#pullrequestreview-3219469691
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Briefly tested on aarch64-darwin.  There is a weird thing though, it seems to take the build time [1980-01-01 00:00:00](https://github.com/NixOS/nixpkgs/blob/9c2a8e4d5a12dd887ea2211e7b1f5625ad7c085f/pkgs/stdenv/generic/setup.sh#L580) as in local time zone (UTC+08:00) so it shows 1979-12-31 16:00:00 UTC in the About dialog.

Reviewed-by: Prince213 <Prince213@users.noreply.github.com>
