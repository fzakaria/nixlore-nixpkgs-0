From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Thu, 24 Jul 2025 15:02:29 +0000
Message-ID: <426525.c3113820363@nixpkgs.nixlore.dev>
In-Reply-To: <426525@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#issuecomment-3113820363
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. What are `phira-main`, `phira-monitor` and `prpr-pbc` in `$out/bin`? Are they supposed to work? Currently they just exit with segfault.
2. It is copying the whole `assets` to `~/.local/share/phira` on launch. Can we prevent that? Downloaded files should be in `~/.local/share/phira/data` I guess.
3. Would be good to provide a desktop file and an icon.
