From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove assert on linux
Date: Thu, 24 Jul 2025 11:04:57 +0000
Message-ID: <427219.c3113036875@nixpkgs.nixlore.dev>
In-Reply-To: <427219@nixpkgs.nixlore.dev>
References: <427219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427219#issuecomment-3113036875
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failing an assertion is an accepted signal to drop that package variant.

Not anymore with the plan in #426629.

But I see we need to do more to be able to remove the linux assert.
