From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Tue, 26 May 2026 08:59:30 +0000
Message-ID: <523026.c4542489617@nixpkgs.nixlore.dev>
In-Reply-To: <523026@nixpkgs.nixlore.dev>
References: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026#issuecomment-4542489617
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes it easier to maintain nixos-specific patches without having to resort to a fork of systemd as it used to: https://github.com/NixOS/nixpkgs/pull/488508 and https://github.com/NixOS/nixpkgs/issues/80038

The main issue I see is that it makes it a lot harder for the security team to ensure that PRs like this one really added the commits it pretends to add. I guess they'll have to basically check line by line against the real upstream commits...
