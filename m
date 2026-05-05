From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [25.11] fluxcd: 2.7.5 -> 2.8.6
Date: Tue, 05 May 2026 06:58:07 +0000
Message-ID: <515651.c4377138944@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651#issuecomment-4377138944
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex  good ideas.
The version bump now contains the tmpdir hook via  (f71788b & 255249f).
There's now basically no diff between this patch and master (at the time i opened this backport) aside from the go version.

The flux-operator-mcp maintainer backport from https://github.com/NixOS/nixpkgs/pull/515072 is now stacked on top as well.
