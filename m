From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opensearch-py: fix build by cherrypicking upstream fix commit
Date: Sat, 30 Aug 2025 05:48:58 +0000
Message-ID: <437778.c3238977384@nixpkgs.nixlore.dev>
In-Reply-To: <437778@nixpkgs.nixlore.dev>
References: <437778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437778#issuecomment-3238977384
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86)` needs to become `++ lib.optionals stdenv.hostPlatform.isDarwin`

Thanks @sarahec, fixed in latest iteration.
