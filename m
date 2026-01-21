From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: add --set-from-file option
Date: Wed, 21 Jan 2026 17:27:30 +0000
Message-ID: <478261.c3779912542@nixpkgs.nixlore.dev>
In-Reply-To: <478261@nixpkgs.nixlore.dev>
References: <478261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478261#issuecomment-3779912542
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that `make-wrapper` and `make-binary-wrapper` should have an identical interfaces and 1-to-1 compatible with each other. So the `--set-from-file` flag should also be introduced to `make-wrapper` seen at pkgs/build-support/setup-hooks/make-wrapper.sh

They already don't - I'm happy to add this in the future, but I'd prefer to merge incrementally.
