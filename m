From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.debugpy
Date: Sun, 24 May 2026 22:52:48 +0000
Message-ID: <469582.c4530417622@nixpkgs.nixlore.dev>
In-Reply-To: <469582@nixpkgs.nixlore.dev>
References: <469582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469582#issuecomment-4530417622
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the issue is with a flaky test that hangs (and I haven't narrowed down the root cause). There have been a few attempts, but none of them seemed to have fixed the issue.

It usually surfaces when you build multiple other packages from source at the same time as debugpy. Eventually the build works and that gets cached.
