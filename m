From: "leander-hass" <leander-hass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: 2.26.19.17 -> 2.26.28.15
Date: Wed, 15 Jul 2026 20:30:44 +0000
Message-ID: <541906.c4985003465@nixpkgs.nixlore.dev>
In-Reply-To: <541906@nixpkgs.nixlore.dev>
References: <541906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541906#issuecomment-4985003465
X-GitHub-Login: leander-hass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, of course, my bad! Thank you for the hint.
I ran `export NIXPKGS_ALLOW_UNFREE=1 && nix run github:notklea/nixpkgs/541836/whatsapp-for-mac#whatsapp-for-mac --impure` and got this error:
`error: unable to execute '/nix/store/0wlbsg9wh2s9grdq1wni5cza6w1pax9z-whatsapp-for-mac-2.26.28.15/bin/whatsapp-for-mac': No such file or directory`
