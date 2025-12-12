From: "Sejder" <Sejder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix hardcoded /usr/bin/which paths
Date: Fri, 12 Dec 2025 07:14:05 +0000
Message-ID: <469894.c3645223406@nixpkgs.nixlore.dev>
In-Reply-To: <469894@nixpkgs.nixlore.dev>
References: <469894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469894#issuecomment-3645223406
X-GitHub-Login: Sejder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless of why this is only reproducible for some users, the hardcoded /usr/bin/which is definitely an impurity in the source code, and this should fix the bug that some users are experiencing. Possibly just a temp fix, till the actual reason is found, but it would be nice to have rstudio working
