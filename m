From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.16.6 -> 1.16.7
Date: Tue, 29 Sep 2026 03:53:23 +0000
Message-ID: <552987.r5347507330@nixpkgs.nixlore.dev>
In-Reply-To: <552987@nixpkgs.nixlore.dev>
References: <552987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552987#pullrequestreview-5347507330
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does 1.18 have breaking changes? otherwise, can we just update to 1.18? it seems like it'd be preferable to just be using a supported version unless there's known breakage. some LTS distributions prefer to backport only security patches, but it's fairly common for us in nixpkgs to backport feature additions, especially if it'd make handling security updates easier in the future.

if there is breakage, this seems fine though.

what ci is yelling about: the commit message should be `flatpak: 1.16.6 -> 1.16.6-unstable-2026-09-25` (or whatever the final version ends up being called).
