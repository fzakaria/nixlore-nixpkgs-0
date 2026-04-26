From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cef-binary: 142.0.10 -> 147.0.10
Date: Sun, 26 Apr 2026 19:11:43 +0000
Message-ID: <513755.c4322792317@nixpkgs.nixlore.dev>
In-Reply-To: <513755@nixpkgs.nixlore.dev>
References: <513755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513755#issuecomment-4322792317
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I completely get that, the problem is the setup we are running with Graphite, OSR with GPU acceleration etc. is relatively flaky while chromium is refactoring Linux rendering backends (I'm not a chromium expert but that's what my research while trying to update Graphites cef version suggests), 143-146 had issues that made them not useable for us. 

And yes version incompatibility across cef versions is not that bad anymore, but still has some issues that are likely to break stuff in graphite unexpectedly.
