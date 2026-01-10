From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-chickadee: ensure `chickadee` binary can resolve dynamic libaries via `LD_LIBARY_PATH`
Date: Sat, 10 Jan 2026 22:17:13 +0000
Message-ID: <478696.rc2679030127@nixpkgs.nixlore.dev>
In-Reply-To: <478696.rc2678986634@nixpkgs.nixlore.dev>
References: <478696@nixpkgs.nixlore.dev> <478696.rc2678986634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478696#discussion_r2679030127
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-chickadee/package.nix b/pkgs/by-name/gu/guile-chickadee/package.nix

@pancaek you're right! this is not something i introduced, but i removed both redundant var declarations in https://github.com/NixOS/nixpkgs/pull/478696/commits/556d3eb4fdec42e5218c0d466b498c9b54682b8b.
