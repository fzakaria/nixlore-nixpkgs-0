From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.myst-parser: fix build, cleanup
Date: Tue, 06 Jan 2026 22:35:37 +0000
Message-ID: <477399.c3716611118@nixpkgs.nixlore.dev>
In-Reply-To: <477399@nixpkgs.nixlore.dev>
References: <477399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477399#issuecomment-3716611118
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, thanks for the cleanup. Just wondering why `pythonOlder` has to be removed?

We tend to remove them when the version they mention is older than the lower version "officially supported" in nixpkgs (currently 3.13).
Otherwise, they add maintenance load while not being that helpful in practice.
