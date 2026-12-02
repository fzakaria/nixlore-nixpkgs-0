From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] mutter: fix segfault in `meta_wayland_init_egl`
Date: Wed, 02 Dec 2026 22:08:09 +0000
Message-ID: <596802.r6159889276@nixpkgs.nixlore.dev>
In-Reply-To: <596802@nixpkgs.nixlore.dev>
References: <596802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596802#pullrequestreview-6159889276
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that `mutter{,.tests}` and `nixosTests.gnome` build on `x86_64-linux`
- Writing this from NixOS 26.11 running mutter with this patch applied

Reviewed-by: thunze <thunze@users.noreply.github.com>
