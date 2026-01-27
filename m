From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2025.12.0 -> 2025.12.1
Date: Tue, 27 Jan 2026 04:18:21 +0000
Message-ID: <484274.rc2730174964@nixpkgs.nixlore.dev>
In-Reply-To: <484274.rc2730097693@nixpkgs.nixlore.dev>
References: <484274@nixpkgs.nixlore.dev> <484274.rc2730097693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484274#discussion_r2730174964
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/dont-use-platform-triple.patch b/pkgs/by-name/bi/bitwarden-desktop/dont-use-platform-triple.patch

Okay, I ran a build with `nixpkgs-review` on the 4 main platforms and I got:
- `linux-x64-gnu`
- `linux-arm64-gnu`
- `darwin-x64`
- `darwin-arm64`

These are the names that are looked for in the loader script.
Also, it seems that the loader script no longer even mentions musl, so I think we can safely remove the patch like in your PR.
