From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] signal-desktop: 7.61.0 -> 7.62.0
Date: Sun, 27 Jul 2025 14:32:35 +0000
Message-ID: <426448.c3124456540@nixpkgs.nixlore.dev>
In-Reply-To: <426448@nixpkgs.nixlore.dev>
References: <426448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426448#issuecomment-3124456540
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on the community builder but this test seems to timeout consistently on aarch64 ofborg while x64 is fine:
* unstable PR: https://github.com/NixOS/nixpkgs/runs/46288438332
* previous backport: https://github.com/NixOS/nixpkgs/runs/45942092844
* `signal-destkop-bin`: https://github.com/NixOS/nixpkgs/runs/45004349830
