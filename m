From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 4.0.2 -> 4.0.6
Date: Fri, 12 Sep 2025 18:00:46 +0000
Message-ID: <442360.c3286344648@nixpkgs.nixlore.dev>
In-Reply-To: <442360@nixpkgs.nixlore.dev>
References: <442360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442360#issuecomment-3286344648
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that something weird is up with either fish or atuin, since this breaks the up arrow keybind. Atuin has some logic based on the fish version, but it seems that it isn't detecting the right version.

I'll try to look into it more later.
