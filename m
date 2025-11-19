From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versionCheckHook: Check for --version first
Date: Wed, 19 Nov 2025 17:19:37 +0000
Message-ID: <463218.c3553844121@nixpkgs.nixlore.dev>
In-Reply-To: <463218@nixpkgs.nixlore.dev>
References: <463218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463218#issuecomment-3553844121
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know, I do not know why those people decided to specify that. 

I do know that I've been adding it to my packages as I don't see the point in calling something every time when one knows it's going to fail, both at a test build level and in Hydra.

Edit: and there's also established software like ClickHouse that don't show a version number in their help usage, see: https://hydra.nixos.org/build/312909059/nixlog/2
