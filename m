From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/avahi-daemon: sandboxing breaks avahi's stale PID file recovery; one unclean stop makes every later start fail
Date: Wed, 26 Aug 2026 23:06:56 +0000
Message-ID: <554650.c5432138642@nixpkgs.nixlore.dev>
In-Reply-To: <554650@nixpkgs.nixlore.dev>
References: <554650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554650#issuecomment-5432138642
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe setting [PIDFile=](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#PIDFile=) is the correct move here.
