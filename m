From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Tue, 02 Sep 2025 09:07:48 +0000
Message-ID: <436779.c3244466321@nixpkgs.nixlore.dev>
In-Reply-To: <436779@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#issuecomment-3244466321
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> raise deprecation warning if release.<version>.sha256 is used

This is too early (it breaks evaluation of `nixpkgs`). First add support for `hash`, then replace all uses of `sha256`, finally adds a warnings. Three clear steps, three PRs.
