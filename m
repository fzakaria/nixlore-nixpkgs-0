From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shellbar: init at 1.9.0
Date: Sun, 21 Jun 2026 01:07:18 +0000
Message-ID: <533670.c4760504298@nixpkgs.nixlore.dev>
In-Reply-To: <533670@nixpkgs.nixlore.dev>
References: <533670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533670#issuecomment-4760504298
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get this to build on my machine.  The configure script seems to be missing some build inputs (at least `expat`,  `libxdmcp`, `libsysprof-capture`, and `pcre2`.  Are you sure that the package is being sandboxed properly in your builds?
