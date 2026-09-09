From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angchain-openai: Image token counting SSRF protection can be bypassed via DNS rebinding
Date: Wed, 09 Sep 2026 00:13:48 +0000
Message-ID: <513926.c5593739459@nixpkgs.nixlore.dev>
In-Reply-To: <513926@nixpkgs.nixlore.dev>
References: <513926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513926#issuecomment-5593739459
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `python3Packages.langchain-openai` 1.1.14 and the latest bumps are to 1.4.1 by 040c00a97801 on master and 1.2.1 by a1384a7191e4 on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
