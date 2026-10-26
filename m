From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TextCSV: fix cross-compilation
Date: Mon, 26 Oct 2026 19:26:48 +0000
Message-ID: <579303.c6425326415@nixpkgs.nixlore.dev>
In-Reply-To: <579303@nixpkgs.nixlore.dev>
References: <579303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579303#issuecomment-6425326415
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like you added useless parens and they made the diff unreadable.

The parens are not useless, it was specifically done so that the native build did not change its hash. If I just specify the preconfigure directly on the derivation then on a native build the preconfigure will be set to "" which changes the hash. If you would prefer it to have a different native hash to get around this readability issue, I can do it but it will come at the cost of changed hashes for native builds.
