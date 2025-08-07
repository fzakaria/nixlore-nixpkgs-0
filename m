From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rextendr: fix missing cargo
Date: Thu, 07 Aug 2025 23:34:39 +0000
Message-ID: <430012.r3099051536@nixpkgs.nixlore.dev>
In-Reply-To: <430012@nixpkgs.nixlore.dev>
References: <430012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430012#pullrequestreview-3099051536
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think the broken flag should be removed, this version was removed from CRAN and what's there now is a different version which passes the CRAN checks. Next bump the broken flag will be removed if it's still on CRAN.

Can still merge the fix though.
