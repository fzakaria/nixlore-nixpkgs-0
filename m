From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 25.4.0 -> 25.10.0
Date: Tue, 04 Nov 2025 02:24:06 +0000
Message-ID: <453379.r3413703524@nixpkgs.nixlore.dev>
In-Reply-To: <453379@nixpkgs.nixlore.dev>
References: <453379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453379#pullrequestreview-3413703524
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This update is required to fix the failing build of `skrooge` on [`hydra`](https://hydra.nixos.org/build/311382181) as the latest version includes this [commit](https://invent.kde.org/office/skrooge/-/commit/38bb99c348c6dc9ca861d636f06f176731f5a291) that fixes the build with `Qt 6.10`.

Tracking
https://github.com/NixOS/nixpkgs/issues/457852

Reviewed-by: magicquark <magicquark@users.noreply.github.com>
