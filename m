From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-rs: 0.14.2 -> 0.14.4
Date: Thu, 04 Dec 2025 06:00:07 +0000
Message-ID: <467598.c3610430929@nixpkgs.nixlore.dev>
In-Reply-To: <467598@nixpkgs.nixlore.dev>
References: <467598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467598#issuecomment-3610430929
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This commit upstream](https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/commit/cbc786294804d73b36638cc2fe96df2df9cfe051) made it so that `gst_all_1.gst-plugins-rs.dev` no longer ships a `lib/pkgconfig` directory.
This should probably be remedied? It's what is causing `daikhan` not to build.

Regarding the other build failures out of `nixpkgs-review`:
- I'm [not sure why](https://hydra.nixos.org/job/nixpkgs/unstable/footage.aarch64-darwin) `footage` does not include `meta.platforms = lib.platforms.linux;` in its definition
- `muzika` is [discontinued](https://github.com/vixalien/muzika/issues/220) and maybe ought to be removed from Nixpkgs
