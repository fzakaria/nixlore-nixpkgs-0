From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuned: ppd support is not enabled as expected
Date: Fri, 29 Aug 2025 00:03:13 +0000
Message-ID: <437649.c3235298526@nixpkgs.nixlore.dev>
In-Reply-To: <437649@nixpkgs.nixlore.dev>
References: <437649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437649#issuecomment-3235298526
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've only tested this on GNOME, so I'm a bit surprised to see this. Maybe Plasma calls PPD in a different way and not just by the D-Bus name?

Could you check to see if the compatibility service is actually running with `systemctl status tuned-ppd.service`?
