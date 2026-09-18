From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix crashes with latest gtk
Date: Fri, 18 Sep 2026 04:54:23 +0000
Message-ID: <562818.r5244384102@nixpkgs.nixlore.dev>
In-Reply-To: <562818@nixpkgs.nixlore.dev>
References: <562818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562818#pullrequestreview-5244384102
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

patch seems reasonable. applied this to `ibus` on my system (a non-gnome desktop) and was now able to open several apps (e.g. `gnome-calendar`) from the gnome 51 pr that were immediately SIGSEGVing before.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
