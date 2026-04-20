From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for NixOS tests breakage after Dovecot 2.4/config changes
Date: Mon, 20 Apr 2026 15:13:27 +0000
Message-ID: <509564.c4282021847@nixpkgs.nixlore.dev>
In-Reply-To: <509564@nixpkgs.nixlore.dev>
References: <509564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509564#issuecomment-4282021847
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want `config.services.dovecot2.package.passthru.dovecot_pigeonhole`, so that it matches your package version.
