From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: core dumps at startup since version 51.0 (potential nvidia driver interaction)
Date: Fri, 13 Nov 2026 17:00:22 +0000
Message-ID: <587731.c6859520817@nixpkgs.nixlore.dev>
In-Reply-To: <587731@nixpkgs.nixlore.dev>
References: <587731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587731#issuecomment-6859520817
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be https://gitlab.gnome.org/GNOME/mutter/-/work_items/5204? That stack trace looks similar to yours. The author of that issue also seems to be on NixOS and included a provisional patch. Maybe you could test if that fixes your issue?

Also note that GNOME 51.1 is in progress (https://github.com/NixOS/nixpkgs/pull/584116), which includes mutter 51.1, which happens to include a [change to `meta_wayland_compositor_new`](https://gitlab.gnome.org/GNOME/mutter/-/commit/eb74a9962fb97dca9a4cf23f86ebdab888eef361). Not sure if it's related though, probably not.
