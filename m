From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.plopp: 26.4.0 -> 26.4.1
Date: Tue, 21 Apr 2026 19:30:47 +0000
Message-ID: <512063.r4150307003@nixpkgs.nixlore.dev>
In-Reply-To: <512063@nixpkgs.nixlore.dev>
References: <512063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512063#pullrequestreview-4150307003
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Considering that this package doesn't have any reverse dependencies in nixpkgs, the renames in the [upstream diff](https://github.com/scipp/plopp/compare/26.4.0...26.4.1) should be unproblematic
- Verified that both `python3{13,14}Packages.plopp` build

Reviewed-by: thunze <thunze@users.noreply.github.com>
