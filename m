From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: run tests by default on linux
Date: Sun, 08 Nov 2026 00:08:51 +0000
Message-ID: <584564.r5815683401@nixpkgs.nixlore.dev>
In-Reply-To: <584564@nixpkgs.nixlore.dev>
References: <584564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584564#pullrequestreview-5815683401
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the following packages build:
  - x86_64-linux — `libsoup_3`, `gvfs`, `libshumate`, `gnome-maps`
  - aarch64-linux — `libsoup_3`, `gvfs`, `libshumate`, `gnome-maps`
  - aarch64-darwin — `libsoup_3`, `libshumate`
- Verified basic functionality of `gnome-maps` and some of its parts that use libsoup in particular

Reviewed-by: thunze <thunze@users.noreply.github.com>
