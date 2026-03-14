From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Sat, 14 Mar 2026 16:44:03 +0000
Message-ID: <498801.c4060858084@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4060858084
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed @r-vdp's case is a 'local' switch, without `--target-host` - I didn't realize that before. In that case perhaps more people would be affected than I originally thought.

Just to clarify: does `nixos-rebuild boot` and then a manual activation still work?

It seems tricky to me to prioritize an issue that is inconvenient but does not make a machine unusable, over a fix for an issue that can actually leave remote machines in a broken/unreachable state. But I'll defer to your judgement as maintainer.
