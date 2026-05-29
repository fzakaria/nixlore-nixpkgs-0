From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.4.1 -> 3.4.3
Date: Fri, 29 May 2026 07:39:09 +0000
Message-ID: <522245.c4572145893@nixpkgs.nixlore.dev>
In-Reply-To: <522245@nixpkgs.nixlore.dev>
References: <522245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522245#issuecomment-4572145893
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We _could_ try to pick the actual CVE fixes (maybe at least MEDIUM+HIGH) without the "defense in depth" commits while reading the regression issues and leaving the ones out. This would however be a lot of work. Arch and Gentoo use 3.4.3, Debian picked almost all commits of 3.4.2 and 3.4.3. Gentoo however already has reports that the update also broke their users' use cases: https://bugs.gentoo.org/975525.
