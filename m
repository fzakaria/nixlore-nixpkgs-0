From: "peacock0803sz" <peacock0803sz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: fix build on Darwin with CGO_ENABLED=0 and Go 1.26
Date: Fri, 27 Mar 2026 04:45:40 +0000
Message-ID: <503298.c4140158909@nixpkgs.nixlore.dev>
In-Reply-To: <503298@nixpkgs.nixlore.dev>
References: <503298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503298#issuecomment-4140158909
X-GitHub-Login: peacock0803sz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Already fixed by #502769?

Looks like it's fixed with #502769, CI passed [in staging-next](https://nixpkgs-tracker.ocfox.me/?pr=502769). And I also checked with `aarch64-darwin` and `x86_64-linux` systems
