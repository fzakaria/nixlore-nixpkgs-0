From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-install-tools.passthru.tests.nixos-install-help
Date: Wed, 18 Feb 2026 17:46:00 +0000
Message-ID: <491791.c3922253828@nixpkgs.nixlore.dev>
In-Reply-To: <491791@nixpkgs.nixlore.dev>
References: <491791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491791#issuecomment-3922253828
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` points to the builds starting to fail at 0c601b12bf4e2a9865375595326221e5a8957c08 with #213256, although the `troff` error message was introduced elsewhere (and on staging, so the bisect is taking much longer...)
