From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigsegv: disable stackoverflow tests on x86_64-darwin
Date: Tue, 16 Sep 2025 07:45:09 +0000
Message-ID: <442969.rc2351279331@nixpkgs.nixlore.dev>
In-Reply-To: <442969.rc2347658132@nixpkgs.nixlore.dev>
References: <442969@nixpkgs.nixlore.dev> <442969.rc2347658132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442969#discussion_r2351279331
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsigsegv/package.nix b/pkgs/by-name/li/libsigsegv/package.nix

> As in: let’s not even bother with the `uname` stuff, just disable them.

My reasoning was to keep the checks for the vanishing number of people building libsigsegv on native x86... although I for one hope I won't have to build libsigsegv again.
