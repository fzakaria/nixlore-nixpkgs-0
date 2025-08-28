From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mozilla (thunderbird and firefox): add to release-cuda for nix-community caching
Date: Thu, 28 Aug 2025 11:38:31 +0000
Message-ID: <437809.r3164495324@nixpkgs.nixlore.dev>
In-Reply-To: <437809@nixpkgs.nixlore.dev>
References: <437809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437809#pullrequestreview-3164495324
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message seems somewhat against our documented conventions (as there is no package or package set called `mozilla`), should either be two commits `firefox: add to release-cuda`, `thunderbird: add to release-cuda` or `release-cuda: add thunderbird and firefox` imho (though there does not seem to be a consistent message format for adding packages to the release-cuda set; some prefix the package name and some prefix release-cuda). Other than that, LGTM.
