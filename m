From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.14.0-unstable-2026-01-19 -> 0.16.2
Date: Tue, 19 May 2026 16:57:47 +0000
Message-ID: <520197.c4490090984@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197#issuecomment-4490090984
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would `rust-1.95-v0.16.2` help? I want to say an explicit rust version since I usually upgrade pretty aggressively.

that will then require some manual update in nix when the rust version changes, but it still a good improvement. thank you - i'll update the PR.

(have to wait until #517946 arrives in master with rust 1.95)
