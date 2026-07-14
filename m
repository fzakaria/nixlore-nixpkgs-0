From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueutil: fix build by linking with lld
Date: Tue, 14 Jul 2026 04:41:43 +0000
Message-ID: <541621.c4965460582@nixpkgs.nixlore.dev>
In-Reply-To: <541621@nixpkgs.nixlore.dev>
References: <541621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541621#issuecomment-4965460582
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If possible, could you gate the changes with something like `lib.optionals stdenv.hostPlatform.isDarwin`? It isn't relevant on linux
