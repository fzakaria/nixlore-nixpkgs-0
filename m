From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: fix systemd service executable path
Date: Sun, 01 Feb 2026 08:13:11 +0000
Message-ID: <485323.c3830591471@nixpkgs.nixlore.dev>
In-Reply-To: <485323@nixpkgs.nixlore.dev>
References: <485323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485323#issuecomment-3830591471
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, systemd doesn't even do PATH lookup for ExecStart, so I'm not sure how the upstream service could work properly for anyone.
