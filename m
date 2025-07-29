From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.58 -> 0.3.80
Date: Tue, 29 Jul 2025 17:22:39 +0000
Message-ID: <429273.c3133407026@nixpkgs.nixlore.dev>
In-Reply-To: <429273@nixpkgs.nixlore.dev>
References: <429273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429273#issuecomment-3133407026
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

great catch!

i can confirm adding `@octokit/rest` to the dependencies of `packages/opencode/` (and updating the hash of the `node_modules` package correctly... i always forget) fixes the missing dependency issue and the build overall :grin: i just made an easy patch to fix things for now:

https://github.com/muni-corn/dotfiles/commit/6869bda78c90944068aa1dceca37f1688787bc0a#diff-cf44ced9a671f3d813573d208cb36c50b1fdd31b0f538612427c058f4ceeff72
