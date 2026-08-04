From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire: depends on systemd even when enableSystemd is false
Date: Tue, 04 Aug 2026 12:39:15 +0000
Message-ID: <549074.c5179192195@nixpkgs.nixlore.dev>
In-Reply-To: <549074@nixpkgs.nixlore.dev>
References: <549074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549074#issuecomment-5179192195
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the systemd-user-service build option needs to be disabled when there's no systemd.  Please submit a PR.  I'm not using PipeWire with libudev-zero any more so if you want it to keep working you might have to take over maintenance of it.
