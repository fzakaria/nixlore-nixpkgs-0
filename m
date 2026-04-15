From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: nspawn fails to resolve users without host `getent` on path
Date: Wed, 15 Apr 2026 10:01:55 +0000
Message-ID: <510036.c4251091352@nixpkgs.nixlore.dev>
In-Reply-To: <510036@nixpkgs.nixlore.dev>
References: <510036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510036#issuecomment-4251091352
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't expect the systemd team to backport these changes. Interesting.

The solution is to wrap nspawn with getent. Will look into this.
