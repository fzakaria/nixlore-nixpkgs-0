From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tmpfiles errors when mount is noatime
Date: Thu, 28 May 2026 09:25:40 +0000
Message-ID: <523026.c4562562840@nixpkgs.nixlore.dev>
In-Reply-To: <523026@nixpkgs.nixlore.dev>
References: <523026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523026#issuecomment-4562562840
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built and booted on systemd v260.2 and I can confirm 2 things:
- this PR patch doesn't apply anymore
- the `noatime` bug is indeed fixed!

Sorry I didn't catch that but since I didn't get any answers from the systemd devs I didn't look too hard.
