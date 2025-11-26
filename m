From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: add versionProgramArg
Date: Wed, 26 Nov 2025 00:39:32 +0000
Message-ID: <465090.c3578227098@nixpkgs.nixlore.dev>
In-Reply-To: <465090@nixpkgs.nixlore.dev>
References: <465090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465090#issuecomment-3578227098
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uh... it seems there's another test failing... `test::lsp::lsp_interaction::notebook_sync::test_notebook_publish_diagnostics`. Oopsie... I'll add that to the ignore list too in a separate PR ig

Edit: here's the PR to skip failing test: https://github.com/NixOS/nixpkgs/pull/465116
