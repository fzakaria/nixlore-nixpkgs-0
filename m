From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: add matrix team to maintainers
Date: Tue, 14 Jul 2026 14:39:12 +0000
Message-ID: <536915.c4970436744@nixpkgs.nixlore.dev>
In-Reply-To: <536915@nixpkgs.nixlore.dev>
References: <536915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536915#issuecomment-4970436744
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out the `meta.teams` field does not exist in `./nixos/tests`... I actually broke the test here. Fix incoming.
