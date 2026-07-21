From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyportainer: 1.0.41 -> 1.0.42
Date: Tue, 21 Jul 2026 23:35:47 +0000
Message-ID: <543673.c5040152841@nixpkgs.nixlore.dev>
In-Reply-To: <543673@nixpkgs.nixlore.dev>
References: <543673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543673#issuecomment-5040152841
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set `__darwinAllowLocalNetworking = true;`, otherwise LGTM.

Built all 3 rebuilds on both linux platforms as-is. Also built both darwin rebuilds, with the sandbox, with __darwinAllowLocalNetworking set. (It fails on Darwin with sandbox without the flag.)
