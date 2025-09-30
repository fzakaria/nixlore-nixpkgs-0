From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 18:39:23 +0000
Message-ID: <447404.c3353365319@nixpkgs.nixlore.dev>
In-Reply-To: <447404@nixpkgs.nixlore.dev>
References: <447404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447404#issuecomment-3353365319
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a couple minor regressions (not in this PR, in the tree) around changes that https://github.com/NixOS/nixpkgs/issues/301014 introduced.

Anything that uses `./.` as `src` will get an unintentional rebuild with refactoring.
