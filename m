From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0.2-nightly-2025-08-22 -> 0.2-nightly-2025-09-02
Date: Tue, 02 Sep 2025 21:21:57 +0000
Message-ID: <439505.r3178166340@nixpkgs.nixlore.dev>
In-Reply-To: <439505@nixpkgs.nixlore.dev>
References: <439505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439505#pullrequestreview-3178166340
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog issue is unfortunate but ultimately pretty minor. Otherwise LGTM.

Basic functionality is working on X11 + Wayland. nixpkgs-review failed for me on darwin (seems to be an eval issue at master right now on darwin?) so I'll test it manually.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439505`
Commit: `caa18496b39af8f68dc72b2ac4eb436898b844fc`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruffle

Reviewed-by: jchv <jchv@users.noreply.github.com>
