From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Tue, 26 May 2026 08:50:39 +0000
Message-ID: <523026.c4542368588@nixpkgs.nixlore.dev>
In-Reply-To: <523026@nixpkgs.nixlore.dev>
References: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026#issuecomment-4542368588
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not visible in the diff but there is a special "PATCH POLICY" in systemd: https://github.com/PaulGrandperrin/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L213
