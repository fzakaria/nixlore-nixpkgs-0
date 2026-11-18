From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acr-cli: 0.19 -> 0.21
Date: Wed, 18 Nov 2026 13:17:43 +0000
Message-ID: <574346.c6979711982@nixpkgs.nixlore.dev>
In-Reply-To: <574346@nixpkgs.nixlore.dev>
References: <574346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574346#issuecomment-6979711982
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests in the package is failing because it does not use relative timestamp. Fixed in https://github.com/Azure/acr-cli/pull/741, waiting for them to make a new release tag
