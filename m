From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Mon, 08 Sep 2025 13:46:34 +0000
Message-ID: <437667.c3266419220@nixpkgs.nixlore.dev>
In-Reply-To: <437667@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#issuecomment-3266419220
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release plan can be the following:

1. Merge in `master` (targets `unstable`).
2. Backport in release branches to fix and allow users to configure multiple instances.

Another contribution can deprecate the runtime directory `anubis` and fix the default `BIND` and `METRICS_BIND`.
We can wait for few releases for that to let users migrate according to the warning.
