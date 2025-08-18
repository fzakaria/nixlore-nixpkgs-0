From: "dbdr" <dbdr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy3: withPackages fails for numpy
Date: Mon, 18 Aug 2025 08:39:43 +0000
Message-ID: <434497.c3195697359@nixpkgs.nixlore.dev>
In-Reply-To: <434497@nixpkgs.nixlore.dev>
References: <434497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434497#issuecomment-3195697359
X-GitHub-Login: dbdr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just figured out this was fixed by https://github.com/NixOS/nixpkgs/commit/7ecebd4a14589e16f2800b63506fa919bf53f413

The fix is just not included in 25-05.
