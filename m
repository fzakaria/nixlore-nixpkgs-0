From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] xeus-cpp: init at 0.10.0
Date: Tue, 01 Sep 2026 01:03:23 +0000
Message-ID: <558639.c5486966982@nixpkgs.nixlore.dev>
In-Reply-To: <558639@nixpkgs.nixlore.dev>
References: <558639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558639#issuecomment-5486966982
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @pbsds and @mcbarton -- do you think we could backport these new packages from #537184 so they're available in release 26.05?

I removed the commit which deprecated `xeus-cling`, since that didn't seem appropriate to do in a backport. So this is only new packages.
