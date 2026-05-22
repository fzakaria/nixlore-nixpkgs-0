From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add simple-container, nixos/release{,-small}: add nixosTests.simple-container
Date: Fri, 22 May 2026 05:38:54 +0000
Message-ID: <522886.c4515383715@nixpkgs.nixlore.dev>
In-Reply-To: <522886@nixpkgs.nixlore.dev>
References: <522886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522886#issuecomment-4515383715
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to wire up `nixosTests.simple-container` the same as `nixosTests.simple` for GHA CI to catch mass rebuilds of the container nixosTests?

https://github.com/NixOS/nixpkgs/blob/41e82f1ac605475ad94b2421fdaa065eb9e4be79/ci/eval/compare/default.nix#L191

https://github.com/NixOS/nixpkgs/blob/41e82f1ac605475ad94b2421fdaa065eb9e4be79/ci/github-script/check-target-branch.js#L101-L102
