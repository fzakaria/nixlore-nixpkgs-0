From: "ibbem" <ibbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-git-helper,python3Packages.{hystack-ai,molecule}: Use /tmp as a temporary home directory
Date: Sun, 17 May 2026 14:41:32 +0000
Message-ID: <484555.c4471023979@nixpkgs.nixlore.dev>
In-Reply-To: <484555@nixpkgs.nixlore.dev>
References: <484555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484555#issuecomment-4471023979
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `python3Packages.molecule` also contains this issue (although only in a test package). Hence, I rebased again and fixed this one too.
