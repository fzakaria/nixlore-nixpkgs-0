From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefer-remote-fetch: add extendMkDerivation-based approach
Date: Wed, 12 Nov 2025 13:33:34 +0000
Message-ID: <457426.c3521971451@nixpkgs.nixlore.dev>
In-Reply-To: <457426@nixpkgs.nixlore.dev>
References: <457426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457426#issuecomment-3521971451
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! I forgot `fetchgit.getRevWithTag`. The by-`<pkg>.override` method surely handles this better.
