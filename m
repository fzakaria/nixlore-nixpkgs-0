From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-rs: 0.14.4 -> 0.15.3
Date: Sun, 19 Jul 2026 23:00:18 +0000
Message-ID: <534714.c5017700828@nixpkgs.nixlore.dev>
In-Reply-To: <534714@nixpkgs.nixlore.dev>
References: <534714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534714#issuecomment-5017700828
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, makes sense. The meson flag override is already floating around in some other places, it would be nice to have a proper `disabledTests` feature for meson.

I forgot to write about this earlier, but I also added some previously unpackaged plugins in this patch, added some plugin list verification logic as well as some tests for the generated pkg-config files. But you've probably already seen that.
