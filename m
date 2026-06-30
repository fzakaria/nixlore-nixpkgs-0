From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "netavark: 1.17.2 -> 2.0.0"
Date: Tue, 30 Jun 2026 12:09:00 +0000
Message-ID: <537016.r4600149488@nixpkgs.nixlore.dev>
In-Reply-To: <537016@nixpkgs.nixlore.dev>
References: <537016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537016#pullrequestreview-4600149488
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All the versions Buildah v1.44.0, Skopeo v1.23, Netavark and Aardvark v2.0.0 meet the requirements for podman v6 on master, except podman itself #536860

We have two options:

1. I think we need to provide multi version `podman_5`, `podman_6` and set `podman = podman_5` as the default for now, as v6 looks like too much of a severe breaking update.
2. If we decide to just go with v6 #536860, then `netavark` needs to be updated again.

Anyway the current nixos-unstable is in a broken state so I approve this.

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
