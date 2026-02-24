From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayshot: 1.3.1 -> 1.4.5
Date: Tue, 24 Feb 2026 15:12:31 +0000
Message-ID: <493595.c3952789071@nixpkgs.nixlore.dev>
In-Reply-To: <493595@nixpkgs.nixlore.dev>
References: <493595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493595#issuecomment-3952789071
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @id3v1669 Here's the draft PR for #493234. I didn't exhaustively test but the checkPhase ran and `--clipboard` worked (which is what I'm gunning for).

Looks good, just one thing I'm not sure about myself. If you check flake in wayshot repo, they use `glib` and don't use `egl-wayland`. I did the test build without `egl-wayland` and it works fine, any reason why it was added? If you rely on error during build mentioning egl, it's covered by `libGL` you added. Anyway package builds and runs.
ps. I didn't commit for a while, so double-check your formatting as it's something that I can't help with.
