From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.globus-sdk: 3.63.0 -> 4.3.1
Date: Sat, 07 Feb 2026 02:00:44 +0000
Message-ID: <448486.c3863334625@nixpkgs.nixlore.dev>
In-Reply-To: <448486@nixpkgs.nixlore.dev>
References: <448486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448486#issuecomment-3863334625
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you add `__darwinAllowLocalNetworking = true;` to the wrong package, the globus-sdk need it, not globus-cli.
