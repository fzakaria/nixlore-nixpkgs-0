From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jocalsend
Date: Tue, 18 Nov 2025 19:04:43 +0000
Message-ID: <462862.c3549150960@nixpkgs.nixlore.dev>
In-Reply-To: <462862@nixpkgs.nixlore.dev>
References: <462862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462862#issuecomment-3549150960
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building does not happen in CI in general, so there won't be any failing checks for that. There is ofborg, which does *some* builds - but not for unfree packages like this. They are just skipped.

So these need to be built manually to test.
