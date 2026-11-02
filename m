From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: add setting `boot.tmp.perUser`
Date: Mon, 02 Nov 2026 11:53:46 +0000
Message-ID: <572933.c6576477336@nixpkgs.nixlore.dev>
In-Reply-To: <572933@nixpkgs.nixlore.dev>
References: <572933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572933#issuecomment-6576477336
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Been using this since some time without issues. There are some programs that still write to /tmp, but I think that's an issue on the program not respecting $TMP or $TMPDIR.

Which ones? For me it's only systemd, sddm, and some x11 sockets. Systemd and sddm afaik run before PAM, so this method cannot work for them.
Not sure about those random x11 sockets, that's probably some very legacy stuff.
