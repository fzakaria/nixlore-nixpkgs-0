From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Sun, 27 Sep 2026 13:22:26 +0000
Message-ID: <513476.c5856237608@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-5856237608
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building those 4 with `--check --option sandbox true` and only `spacecookie` failed due to the `socket` dependency which still fails its test suite even with `--option sandbox false` and disabled firewall. 

> While it might not be complete, it's certainly not a regression - even with the 4 failing builds. So LGTM as-is as well.

Agreed, queueing
