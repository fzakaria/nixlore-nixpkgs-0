From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dsniff
Date: Sun, 07 Dec 2025 13:11:47 +0000
Message-ID: <468669.c3622030716@nixpkgs.nixlore.dev>
In-Reply-To: <468669@nixpkgs.nixlore.dev>
References: <468669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468669#issuecomment-3622030716
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what you are saying is that it is actually `libnet` that fails to build? You should probably provide its build logs (but also from your report it is impossible to find out which Nixpkgs revision, or even which branch, you are using, there are recent PRs merged like https://github.com/NixOS/nixpkgs/pull/467210 that might need to propagate to the branch you use)
