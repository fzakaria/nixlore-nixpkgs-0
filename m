From: "sudoer777" <sudoer777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: killed due to invalid signature (aarch64-darwin, macOS 27 Beta 4)
Date: Fri, 07 Aug 2026 22:59:21 +0000
Message-ID: <550300.c5223026476@nixpkgs.nixlore.dev>
In-Reply-To: <550300@nixpkgs.nixlore.dev>
References: <550300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550300#issuecomment-5223026476
X-GitHub-Login: sudoer777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, for the report. This could be related to [#549496](https://github.com/NixOS/nixpkgs/issues/549496). In that case the fix has been merged in [#549498](https://github.com/NixOS/nixpkgs/pull/549498), could you maybe test with the recent version on `master` and report back if the issue persists?

I tried a couple hours ago with `nix run "github:NixOS/nixpkgs/master#opencode"` and had the same problem.
