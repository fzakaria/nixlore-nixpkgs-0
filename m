From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: improve detection of non-bash shells
Date: Fri, 10 Oct 2025 23:43:27 +0000
Message-ID: <447600.r3326283975@nixpkgs.nixlore.dev>
In-Reply-To: <447600@nixpkgs.nixlore.dev>
References: <447600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447600#pullrequestreview-3326283975
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we shouldn't do this. `NIX_BUILD_SHELL` is not currently used widely, and supporting polyglot shell scripts is a fools errand.
