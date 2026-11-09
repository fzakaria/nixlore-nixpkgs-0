From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_python314Packages.plotly_6.8.0_=E2=86=92_7.?= =?utf-8?q?1.0?=
Date: Mon, 09 Nov 2026 19:13:05 +0000
Message-ID: <569952.c6748997074@nixpkgs.nixlore.dev>
In-Reply-To: <569952@nixpkgs.nixlore.dev>
References: <569952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569952#issuecomment-6748997074
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I owe you an update on why we haven't made the upgrade. The problem is that `kaleido` used to bundle `chromium` in a portable form (we could build it on Linux and Darwin/MacOS). `kaleido` has dropped that bundling in favor of downloading a browser at runtime. This doesn't work with Nix's approach.

We have `chromium` on Linux but cannot build it on Darwin. We had a chromium-browser we could bundle, but it was dropped suddenly.

The other maintainer and I are looking for options, and this has stymied both of us for months.
