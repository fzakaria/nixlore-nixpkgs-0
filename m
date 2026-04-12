From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: serverConfig never updates when qBittorrent.conf exists.
Date: Sun, 12 Apr 2026 17:51:38 +0000
Message-ID: <503103.c4232141802@nixpkgs.nixlore.dev>
In-Reply-To: <503103@nixpkgs.nixlore.dev>
References: <503103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503103#issuecomment-4232141802
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well you're overriding ExecStartPre, so yes? That's expected?

I mean, it doesn't work without override, so I did override to persist current config (as file), once I use default `ExecStartPre` it produces what I provided
