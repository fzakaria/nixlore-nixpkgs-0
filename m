From: "proski" <proski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] sqlite, sqlite-analyzer: 3.51.2 -> 3.51.3
Date: Fri, 14 Aug 2026 20:06:40 +0000
Message-ID: <552480.c5297673401@nixpkgs.nixlore.dev>
In-Reply-To: <552480@nixpkgs.nixlore.dev>
References: <552480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552480#issuecomment-5297673401
X-GitHub-Login: proski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was made aware of CVE-2026-11822 and CVE-2026-11824 that might affect sqlite 3.51.3. Both were fixed in 3.53.2. So it makes sense to do a backport of 3.53.3. Closing this PR.
