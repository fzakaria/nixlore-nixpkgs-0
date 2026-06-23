From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny{-unwrapped,-desktop}: 4.12.2 -> 4.12.3
Date: Tue, 23 Jun 2026 16:00:07 +0000
Message-ID: <534269.rc3461132247@nixpkgs.nixlore.dev>
In-Reply-To: <534269.rc3460997870@nixpkgs.nixlore.dev>
References: <534269@nixpkgs.nixlore.dev> <534269.rc3460997870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534269#discussion_r3461132247
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix

I just noticed only desktop 4.12.4 just got released, which means the Cinny version is now out of sync. This release [does not include any code changes](https://github.com/cinnyapp/cinny-desktop/compare/v4.12.3...v4.12.4), so I'm tempted to keep it at cinny-desktop 4.12.3 still. I'll amend my commit with the correct jq query.
