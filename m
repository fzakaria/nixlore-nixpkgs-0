From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 1.14.0 -> 1.15.0
Date: Mon, 04 May 2026 14:38:55 +0000
Message-ID: <516483.c4371941377@nixpkgs.nixlore.dev>
In-Reply-To: <516483@nixpkgs.nixlore.dev>
References: <516483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516483#issuecomment-4371941377
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the spurious rebuilds are caused by non-passthru `updateScript` usage: #516531
