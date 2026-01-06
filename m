From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs nongnu packages: Nonexisting revision
Date: Tue, 06 Jan 2026 19:17:24 +0000
Message-ID: <436534.c3715980896@nixpkgs.nixlore.dev>
In-Reply-To: <436534@nixpkgs.nixlore.dev>
References: <436534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436534#issuecomment-3715980896
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That failure is because cgit.git.savannah.gnu.org disables the cgit snapshot service.  Another workaround is to fetch `src` from somewhere else.  Ideally we should fix the issue of using `fetchgit` for its `src`.  PRs are welcome.  I'll address this in the next elisp bump if nobody does it first.
