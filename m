From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.vscode-remote-ssh: drop
Date: Sat, 13 Sep 2025 00:58:43 +0000
Message-ID: <442430.c3287299733@nixpkgs.nixlore.dev>
In-Reply-To: <442430@nixpkgs.nixlore.dev>
References: <442430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442430#issuecomment-3287299733
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is tangential, but I haven't been able to convince myself the remote ssh plugin works at all, at least not under the base situation setup by the test (the current timeout is due to UX changes). If the nack case of the test is removed then the test continually "passes" - it passes in a way that hasn't actually convinced me the extension works... there might be larger architectural changes needed test and extension... I'm not sure how much more time I want to throw away looking at this though as I use nvim
