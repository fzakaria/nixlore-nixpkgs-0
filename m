From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: add missing dependency libxcrypt, set strictDeps to true, fix broken test
Date: Mon, 23 Feb 2026 18:15:28 +0000
Message-ID: <491890.c3946469426@nixpkgs.nixlore.dev>
In-Reply-To: <491890@nixpkgs.nixlore.dev>
References: <491890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491890#issuecomment-3946469426
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of the nixos tests are failing, can you take a look? https://logs.ofborg.org/?key=nixos/nixpkgs.491890&attempt_id=e5911a5b-184b-430e-a720-3490c0c620e4

The tests fail on the master branch too. I have bisected the reason for the failure as this PR https://github.com/NixOS/nixpkgs/pull/470461.

I have pushed a commit to fix the failing test.
