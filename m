From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.obspec: skip pytest-mypy-plugins test under sandbox
Date: Sat, 23 May 2026 14:14:38 +0000
Message-ID: <523365.c4525623272@nixpkgs.nixlore.dev>
In-Reply-To: <523365@nixpkgs.nixlore.dev>
References: <523365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523365#issuecomment-4525623272
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that  these failure was already there, skipping the one and only test should not cause cascading build failures.
