From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] haproxy: fix CVE-2026-90678
Date: Sun, 20 Sep 2026 07:53:08 +0000
Message-ID: <565055.c5748510766@nixpkgs.nixlore.dev>
In-Reply-To: <565055@nixpkgs.nixlore.dev>
References: <565055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565055#issuecomment-5748510766
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice.
> 
> In general, I think we should also bump haproxy to the latest release in the 3.3 branch, given that the bot doesn't do it.

Thanks. Since 3.3.14 does not contain this fix, I'd prefer to keep this security backport narrowly scoped and handle the version update separately.
