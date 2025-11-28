From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cuda_compat-12.8
Date: Fri, 28 Nov 2025 14:19:29 +0000
Message-ID: <465920.c3589511139@nixpkgs.nixlore.dev>
In-Reply-To: <465920@nixpkgs.nixlore.dev>
References: <465920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465920#issuecomment-3589511139
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cuda_compat` is only available on Jetson devices so it's not surprising it's failing to build on `x86_64-linux`. What is surprising is that it's pulling in that dependency and continuing even though it should be marked as both broken and an unsupported system.

What exactly are you building?
