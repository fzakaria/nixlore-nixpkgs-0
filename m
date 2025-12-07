From: "benwis" <benwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.42 -> 0.3.1
Date: Sun, 07 Dec 2025 05:23:12 +0000
Message-ID: <440520.c3621627959@nixpkgs.nixlore.dev>
In-Reply-To: <440520@nixpkgs.nixlore.dev>
References: <440520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440520#issuecomment-3621627959
X-GitHub-Login: benwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my perspective we only need to target the latest version of cargo-leptos with this package. cargo-leptos officially only supports the latest version.

If idmail requires an older version, I'd suggest pinning that version or creating an older version if nix maintainers allow. You could also vendor it from the source.

I don't want to hold back the default package as it interferes with other users. I may create my own PR to move this along.
