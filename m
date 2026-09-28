From: "darktohka" <darktohka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {palemoon-bin,palemoon-gtk2-bin}: Drop
Date: Mon, 28 Sep 2026 08:34:28 +0000
Message-ID: <565356.c5866390784@nixpkgs.nixlore.dev>
In-Reply-To: <565356@nixpkgs.nixlore.dev>
References: <565356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565356#issuecomment-5866390784
X-GitHub-Login: darktohka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A sad state of affairs. I would love to have Pale Moon kept in nixpkgs, but like you've said, important NPAPI plugins like Flash Player depend on GTK2 and don't load with just the GTK3 libraries. So:

I'm working on a GTK2 -> GTK3 shim that should provide the necessary interfaces for plugins to keep functioning, despite no native GTK2 libraries. I have a proof of concept running that already can host Pale Moon's XUL interface and Flash Player to an extent.

Once that work matures I'll be trying to upstream an integration into XUL and/or reintroduce Pale Moon into nixpkgs.
