From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: Fix CMake config for static build
Date: Thu, 09 Apr 2026 18:41:47 +0000
Message-ID: <507822.c4216596935@nixpkgs.nixlore.dev>
In-Reply-To: <507822@nixpkgs.nixlore.dev>
References: <507822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507822#issuecomment-4216596935
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me it looks like the linter didn't really fail, but timed out after 10 minutes.

Wild guess that this is this (now fixed) treefmt issue: https://github.com/numtide/treefmt/issues/677. Update has landed in nixpkgs: https://github.com/NixOS/nixpkgs/pull/507711, but I don't think will be usable until we update ci/pinned.json.

@NixOS/nixpkgs-ci, @brianmcgee FYI. If we see more of these timeouts, it might make sense to update our pinned version of nixpkgs to pull in the latest treefmt.
