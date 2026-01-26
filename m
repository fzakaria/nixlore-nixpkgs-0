From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: 0.20.2 -> 0.22.0
Date: Mon, 26 Jan 2026 01:55:40 +0000
Message-ID: <482536.rc2726149679@nixpkgs.nixlore.dev>
In-Reply-To: <482536.patch.e54e8ea1501c@nixpkgs.nixlore.dev>
References: <482536@nixpkgs.nixlore.dev> <482536.patch.e54e8ea1501c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482536#discussion_r2726149679
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oama/no-githash.patch b/pkgs/by-name/oa/oama/no-githash.patch

Should also patch `oama.cabal` to remove `githash`.  Otherwise, `githash` will be in the closure of built result (at least on darwin where `justStaticExecutables` is not used).
