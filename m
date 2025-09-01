From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Mon, 01 Sep 2025 17:13:51 +0000
Message-ID: <435587.c3242956535@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3242956535
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a configuration bug which *both* fedora *and* NixOS have as a Fedora *and* NixOS specific bug. 

The bug is that you need to have the configuration to allow *your* install of Firefox to be killed *in the right way and at the time you choose* by systemd-oomd. 

That you don't turn on systemd-oomd even when the configuration is possible is *not* an upstream bug unless they promise to make that configuration for you which it seems they don't do at present.
