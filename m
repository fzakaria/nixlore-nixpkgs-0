From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/transmission: doesn't listen for local peer discovery on IPv4
Date: Wed, 05 Aug 2026 15:54:00 +0000
Message-ID: <549497.c5194077383@nixpkgs.nixlore.dev>
In-Reply-To: <549497@nixpkgs.nixlore.dev>
References: <549497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549497#issuecomment-5194077383
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AstroSnail, thanks for tracking down this problem. Do you want to open a PR to fix it?
AFAIU: to remove `"network.target"` in `after`, and to put `"network-online.target"` in both `after` and `wants`.
Otherwise tell me and I'll open the PR.
