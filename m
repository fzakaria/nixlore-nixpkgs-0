From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: soup-init: Use libdl instead of gmodule in `soup2_is_loaded`
Date: Mon, 08 Dec 2025 07:03:11 +0000
Message-ID: <468891.c3625312453@nixpkgs.nixlore.dev>
In-Reply-To: <468891@nixpkgs.nixlore.dev>
References: <468891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468891#issuecomment-3625312453
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could also bump `libsoup_3` to point to [the current head of the `libsoup-3.6` branch](https://gitlab.gnome.org/GNOME/libsoup/-/commit/2316e56a5502ac4c41ef4ff56a3266e680aca129) upstream (the PR title might then be "libsoup: 3.6.5 -> 3.6.5-unstable-2025-07-22"). But that would cause many many more rebuilds so I opted for just this.
