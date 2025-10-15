From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 13:57:33 +0000
Message-ID: <450602.c3406581899@nixpkgs.nixlore.dev>
In-Reply-To: <450602@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#issuecomment-3406581899
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I wrote a descent comment near the `doInstallCheck = false;` line in the keymap-drawer override - indeed if `keymap-drawer` only needs the devicetree grammer it can take the risk that things don't work well with the other grammars. @MattSturgeon please verify that it functions correctly, and the PR should be good to go.
