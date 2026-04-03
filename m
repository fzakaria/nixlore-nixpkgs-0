From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Fri, 03 Apr 2026 10:22:20 +0000
Message-ID: <506150.r4055015327@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4055015327
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 I have added the other 3 platforms.

My testing capabilities are limited to Apple Silicon macOS.
I assume the CI can still test the rest for me?

Also, the mpm documentation does not have different download URLs for different CPU architectures, so I assume the binaries work fine as long as we download Darwin for Darwin and Linux for Linux.
