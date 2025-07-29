From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/testing: add separate configuration option for composability
Date: Tue, 29 Jul 2025 18:47:27 +0000
Message-ID: <427207.c3133656669@nixpkgs.nixlore.dev>
In-Reply-To: <427207@nixpkgs.nixlore.dev>
References: <427207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427207#issuecomment-3133656669
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I chose `types.raw` because `deferredModule` hides the filepath behind an imports that does not give us what we need.
