From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix-build on musl
Date: Sat, 20 Jun 2026 09:20:45 +0000
Message-ID: <533444.c4757140390@nixpkgs.nixlore.dev>
In-Reply-To: <533444@nixpkgs.nixlore.dev>
References: <533444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533444#issuecomment-4757140390
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will inevitably break again once they stop applying, because I'm not testing musl and neither is the build farm.

I'm reluctant to take 7 patches going back to Firefox 146 when it's unclear whether they are being upstreamed.
