From: "ribru17" <ribru17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ts_query_ls
Date: Wed, 30 Jul 2025 14:57:36 +0000
Message-ID: <429584.c3136728109@nixpkgs.nixlore.dev>
In-Reply-To: <429584@nixpkgs.nixlore.dev>
References: <429584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429584#issuecomment-3136728109
X-GitHub-Login: ribru17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the results should be sorted before test checks are run to prevent random orderings which cause test failure. Not sure why it works consistently on my machine/GHA though🤷

Edit: probably because this report is on macos while the GHA and my computer is on x86 linux
