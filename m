From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.8.0 -> 3.8.1
Date: Wed, 04 Nov 2026 15:54:17 +0000
Message-ID: <581993.r5771426934@nixpkgs.nixlore.dev>
In-Reply-To: <581993@nixpkgs.nixlore.dev>
References: <581993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581993#pullrequestreview-5771426934
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Built on platform:
  - `x86_64-linux` — `libsoup_3`, `gvfs`, `libshumate`, `gnome-maps`
  - `aarch64-linux` — `libsoup_3`, `gvfs`, `libshumate`, `gnome-maps`
  - `aarch64-darwin` — `libsoup_3`, `libshumate`
- Verified that `libsoup_3` with `doCheck` enabled only fails HSTS-related tests on `x86_64-linux`, which is consistent with the comment above `doCheck = false;`
- Tested basic functionality of `gnome-maps` on `x86_64-linux`: parts that use libsoup

Reviewed-by: thunze <thunze@users.noreply.github.com>
