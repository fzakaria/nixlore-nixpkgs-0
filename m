From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xinetd: drop
Date: Sat, 03 Jan 2026 12:08:16 +0000
Message-ID: <476499.c3707011559@nixpkgs.nixlore.dev>
In-Reply-To: <476499@nixpkgs.nixlore.dev>
References: <476499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476499#issuecomment-3707011559
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> arch removed it in 2023, lets do the same

I wouldn't count that as a reason to remove it. Debian and suse for example still package it.

Let's rather look at the users and maintenance status.

Judging by #476485 the package is likely still in use. @eldondev can you confirm you need this package? 
The maintenance status is ambiguous. The repo is not archived and it's still distributed by suse which is also the upstream. It's also "finished" software. On the other hand I see several unaddressed issues and PRs.
