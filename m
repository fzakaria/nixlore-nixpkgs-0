From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: make `separateDebugInfo` work without broken symlinks
Date: Mon, 01 Sep 2025 20:09:31 +0000
Message-ID: <438291.c3243192176@nixpkgs.nixlore.dev>
In-Reply-To: <438291@nixpkgs.nixlore.dev>
References: <438291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438291#issuecomment-3243192176
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the --disable-stripping flag should also depend on separateDebugInfo?

we strip anyway (when separateDebuginfo is false), so it's not necessary
