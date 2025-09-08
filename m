From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taplo: add shell completions
Date: Mon, 08 Sep 2025 06:45:47 +0000
Message-ID: <441089.c3264843111@nixpkgs.nixlore.dev>
In-Reply-To: <441089@nixpkgs.nixlore.dev>
References: <441089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441089#issuecomment-3264843111
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added `!stdenv.hostPlatform.isDarwin` as an additional check.

Regarding the `servo` build failures, `servo` is currently broken and has this issue open to fix it: https://github.com/NixOS/nixpkgs/issues/439547.
