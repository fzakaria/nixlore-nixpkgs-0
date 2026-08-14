From: "mornepousse" <mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minicom: 2.10 -> 2.11.1
Date: Fri, 14 Aug 2026 04:31:31 +0000
Message-ID: <493303.c5289502567@nixpkgs.nixlore.dev>
In-Reply-To: <493303@nixpkgs.nixlore.dev>
References: <493303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493303#issuecomment-5289502567
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux. Used it as an actual serial console over a CH340
adapter at 115200 baud, against two targets: an embedded Debian box and an
ESP32. RX and TX both fine, and `Ctrl-A` Z/O/X behave as expected.

Note the PR description is stale — it mentions 2.11, but the diff builds
2.11.1, which is what `minicom --version` prints.
