From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] consul: 1.21.4 -> 1.21.5
Date: Sun, 05 Oct 2025 15:22:23 +0000
Message-ID: <448728.c3369128913@nixpkgs.nixlore.dev>
In-Reply-To: <448728@nixpkgs.nixlore.dev>
References: <448728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448728#issuecomment-3369128913
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, that doesn't seem to work: even when replacing the Go version across the 16 files they bumped it in, I get `go: github.com/hashicorp/consul/api in vendor/modules.txt requires go >= 1.25.0 (running go 1.24.6; GOTOOLCHAIN=local)`.

I'm proposing to backport Go 1.25:
* #448881
* #448882
