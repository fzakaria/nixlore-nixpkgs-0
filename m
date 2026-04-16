From: "starsep" <starsep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 3.2.0 -> 3.2.2
Date: Thu, 16 Apr 2026 20:33:36 +0000
Message-ID: <510687.r4124105256@nixpkgs.nixlore.dev>
In-Reply-To: <510687@nixpkgs.nixlore.dev>
References: <510687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510687#pullrequestreview-4124105256
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I built locally and I see 3.2.2 in `About Bruno`. But I think it's due `postPatch`, not actually 3.2.2 code running.

https://github.com/user-attachments/assets/97600cea-9099-4887-9860-c99714fe9e91

If I replace hashes with `lib.fakeHash` they change
