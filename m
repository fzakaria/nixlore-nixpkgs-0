From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.perf: remove perl dependency
Date: Mon, 04 Aug 2025 19:46:22 +0000
Message-ID: <430729.r3085536707@nixpkgs.nixlore.dev>
In-Reply-To: <430729@nixpkgs.nixlore.dev>
References: <430729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430729#pullrequestreview-3085536707
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be preferable to not install the tests in the first place.  It looks like we should be able to do that by setting `installTargets` to `[ "install-tools" "install-man" ]`.
