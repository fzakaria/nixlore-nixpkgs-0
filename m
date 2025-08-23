From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] froide: don't explicitly specify out for postgresql
Date: Sat, 23 Aug 2025 13:38:42 +0000
Message-ID: <436193.c3216998418@nixpkgs.nixlore.dev>
In-Reply-To: <436193@nixpkgs.nixlore.dev>
References: <436193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436193#issuecomment-3216998418
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can already tell that it works, because it results in no rebuilds. There is only a single output now, so with or without `.out` returns the same thing.
