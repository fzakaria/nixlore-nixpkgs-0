From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: interrupt test fails on x86_64-linux some of the time
Date: Mon, 01 Sep 2025 21:12:21 +0000
Message-ID: <439193.c3243261508@nixpkgs.nixlore.dev>
In-Reply-To: <439193@nixpkgs.nixlore.dev>
References: <439193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439193#issuecomment-3243261508
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct exclusion syntax is `"cmd-interrupt"`. THat allws me to rebuild `bmake` a few times without the build failures.
