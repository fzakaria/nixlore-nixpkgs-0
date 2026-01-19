From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.neotest: neotest cannot find treesitter parsers after treesitter master -> main update
Date: Mon, 19 Jan 2026 17:10:56 +0000
Message-ID: <479333.c3769414030@nixpkgs.nixlore.dev>
In-Reply-To: <479333@nixpkgs.nixlore.dev>
References: <479333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479333#issuecomment-3769414030
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall I open a PR to un-remove the subprocess_spec.lua test in the check phase?

dont bother just for that. My bad for not seeing we were already running the tests. Seems like upstream need to test code requiring parser if it's become mandatory. While I dont use neotest, I can help/review related PRs.
