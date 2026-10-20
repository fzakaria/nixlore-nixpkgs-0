From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Tue, 20 Oct 2026 01:25:04 +0000
Message-ID: <574002.c6281136316@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#issuecomment-6281136316
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (There was also dockutil breakage but I believe you had a plan to address it, as per Matrix.)

A few packages were broken. The most notable was .NET. That forced me to retreat a little on the stubs. They’re copied back into `$out/lib` for applications that want to link to the stdlib without going through the Swift compiler. I’ve also fixed some breakage from other things. Those fixes will go in separate PRs. The Swift-related pieces will go here.
