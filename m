From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix darwin build
Date: Thu, 14 May 2026 15:52:11 +0000
Message-ID: <519887.c4452295650@nixpkgs.nixlore.dev>
In-Reply-To: <519887@nixpkgs.nixlore.dev>
References: <519887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519887#issuecomment-4452295650
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I can reproduce. It also happens locally with the main derivation, (using `--check` to force a local build).

I tried with and without the sandbox, it didn't make a difference.

So I assume it might succeed for some other reason with the official builders.
