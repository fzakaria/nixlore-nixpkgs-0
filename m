From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: `ln -sf` grammars instead of `ln -s`
Date: Fri, 10 Apr 2026 21:23:43 +0000
Message-ID: <508719.c4226859939@nixpkgs.nixlore.dev>
In-Reply-To: <508719@nixpkgs.nixlore.dev>
References: <508719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508719#issuecomment-4226859939
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw I tried removing the code to install the parsers and everything build fine. Running the whole testsuite is out of question but it could be interesting to run just some treesitter tests that checks the parsers. For future work
