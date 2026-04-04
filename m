From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider replacing ofborg with builds in GitHub Actions?
Date: Sat, 04 Apr 2026 21:44:12 +0000
Message-ID: <506749.c4187794745@nixpkgs.nixlore.dev>
In-Reply-To: <506749@nixpkgs.nixlore.dev>
References: <506749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506749#issuecomment-4187794745
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion on this, but I want to point out one difference between ofborg and nixpkgs-review: nixpkgs-review currently [does not](https://github.com/Mic92/nixpkgs-review/issues/178) run NixOS tests.

EDIT:

Also, it seems people usually write comments like `@ofborg test ...` to run NixOS tests.
