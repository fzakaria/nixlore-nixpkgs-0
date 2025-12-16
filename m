From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.10 -> 3.2.11
Date: Tue, 16 Dec 2025 21:32:37 +0000
Message-ID: <468782.rc2624811036@nixpkgs.nixlore.dev>
In-Reply-To: <468782.rc2624793810@nixpkgs.nixlore.dev>
References: <468782@nixpkgs.nixlore.dev> <468782.rc2624793810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468782#discussion_r2624811036
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix

I think the best would be adding a `fetchpatch` that points to the commit from the PR (rather than the diff which can change after a new push).
