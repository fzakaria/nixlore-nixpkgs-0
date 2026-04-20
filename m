From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for NixOS tests breakage after Dovecot 2.4/config changes
Date: Mon, 20 Apr 2026 19:29:31 +0000
Message-ID: <509564.c4283689929@nixpkgs.nixlore.dev>
In-Reply-To: <509564@nixpkgs.nixlore.dev>
References: <509564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509564#issuecomment-4283689929
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think dovecot 2.4 on nixos might be missing the `--with-flatcurve` flag.

The separate package is 2.3 only but my 2.4 can't find it.
