From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer driver: accessible only via CUPS web interface and not via Gnome settings
Date: Tue, 17 Feb 2026 19:18:30 +0000
Message-ID: <490798.c3916642356@nixpkgs.nixlore.dev>
In-Reply-To: <490798@nixpkgs.nixlore.dev>
References: <490798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490798#issuecomment-3916642356
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's almost certainly an upstream issue, but I don't use GNOME so I'm not sure which upstream.

I started looking into this because I ran into the same issue with `system-config-printer`. Enabling cups-browsed fixed the issue for me and I wouldn't be surprised if GNOME simply assumes you have that enabled and configured.
