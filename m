From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: add --set-from-file option
Date: Wed, 21 Jan 2026 17:16:57 +0000
Message-ID: <478261.r3688448739@nixpkgs.nixlore.dev>
In-Reply-To: <478261@nixpkgs.nixlore.dev>
References: <478261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478261#pullrequestreview-3688448739
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe that `make-wrapper` and `make-binary-wrapper` should have an identical interfaces and 1-to-1 compatible with each other. So the `--set-from-file` flag should also be introduced to `make-wrapper` seen at pkgs/build-support/setup-hooks/make-wrapper.sh
