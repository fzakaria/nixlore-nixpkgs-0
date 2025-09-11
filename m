From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock, i3status: enable separateDebugInfo (for symbols/sources in gdb)
Date: Thu, 11 Sep 2025 19:33:12 +0000
Message-ID: <440916.c3282372081@nixpkgs.nixlore.dev>
In-Reply-To: <440916@nixpkgs.nixlore.dev>
References: <440916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440916#issuecomment-3282372081
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm well aware that debug info helps with general debugging, but i'm not convinced the caching it treewide is worth it. That however is a separate and much larger discussion.

From your example I gathered that it was OBS that needed the debug symbols and not i3? What would adding them to i3lock and i3status help with?

EDIT: neither of them are particularily expensive rebuilds https://hydra.nixos.org/build/306918057 https://hydra.nixos.org/build/306918073
