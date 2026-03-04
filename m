From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: copy config instead of symlinking to nix store
Date: Wed, 04 Mar 2026 23:29:11 +0000
Message-ID: <482534.r3892625880@nixpkgs.nixlore.dev>
In-Reply-To: <482534@nixpkgs.nixlore.dev>
References: <482534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482534#pullrequestreview-3892625880
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't actually resolve anything for me. Following issue is still present.

> 3\. qBittorrent silently falls back to default/stale settings

In fact, even manually stopping the service, overwriting the config file, and starting the service still leads to qbittorrent ignoring the config file.


Also, there's no `ExecStartPre` here as mentioned in the PR desc.
