From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 28 Sep 2025 18:50:09 +0000
Message-ID: <446307.c3344097991@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3344097991
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I have seen, the idiomatic way to make `/var/lib/crowdsec` and `/etc/crowdsec` accessible to the service, is to use the systemd service options `StateDirectory` and `ConfigurationDirectory`. This would replace `ReadWritePaths` and the tmpfile rules for `rootDir` and `confDir` as systemd will create those dirs automatically. I have set it like this:

After skimming through [systemd.exec](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=) it looks like you're right. Nice one. Thanks!
