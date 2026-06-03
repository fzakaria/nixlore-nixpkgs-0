From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Wed, 03 Jun 2026 11:56:49 +0000
Message-ID: <487046.c4612052894@nixpkgs.nixlore.dev>
In-Reply-To: <487046@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#issuecomment-4612052894
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, so `opencloud.idp-web` just does not build now. Was this ever actually tested?

I believed that `nixpkgs-review` built everything that has changed. I think making it a top level package (or a dependency of a top-level package) would make it visible for these automated checks. If that's not preferred, I'll put it in pnpm tests.
