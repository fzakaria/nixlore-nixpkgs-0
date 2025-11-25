From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/windmill: Add module test
Date: Tue, 25 Nov 2025 15:13:17 +0000
Message-ID: <460410.c3576163950@nixpkgs.nixlore.dev>
In-Reply-To: <460410@nixpkgs.nixlore.dev>
References: <460410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460410#issuecomment-3576163950
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I updated the tests.

Turns out CSharp is not properly packaged into the windmill platform, this needs another (deeper) look.
I'm not adding Rust tests to this PR to get it out of the door. Will tackle that later too.
