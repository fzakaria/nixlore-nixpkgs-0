From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: run tests in debug profile
Date: Thu, 25 Jun 2026 22:00:14 +0000
Message-ID: <528878.c4804522501@nixpkgs.nixlore.dev>
In-Reply-To: <528878@nixpkgs.nixlore.dev>
References: <528878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528878#issuecomment-4804522501
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right.  That would be a good test.

I built on aarch64 and deployed to my server.  Everything works as expected since this PR doesn't change anything about the final artifacts.  It was however much faster to build: this normally takes around 4h on a tiny 2 CPU VM from Hetzner, but now it took only 70m on the same hardware.
