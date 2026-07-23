From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: fix escaping of shell settings values
Date: Thu, 23 Jul 2026 01:23:04 +0000
Message-ID: <544606.r4760061965@nixpkgs.nixlore.dev>
In-Reply-To: <544606@nixpkgs.nixlore.dev>
References: <544606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544606#pullrequestreview-4760061965
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this is indeed the correct implementation. Ideally the `recursiveToString` function is unnecessary, but I understand that existing library functions in Nixpkgs don't quite convert strings in the way the module expects them to.

I'm waiting for CI to run again, as it failed through no fault of your own.
