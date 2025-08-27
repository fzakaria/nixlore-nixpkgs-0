From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] spidermonkey_91: drop
Date: Wed, 27 Aug 2025 04:27:53 +0000
Message-ID: <437376.c3226696844@nixpkgs.nixlore.dev>
In-Reply-To: <437376@nixpkgs.nixlore.dev>
References: <437376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437376#issuecomment-3226696844
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is rebuilding 5k+ packages that depend on the remaining spidermonkey releases, probably from dropping `postPatch = optionalString` or `broken =` since an unset attr is different from an empty or null attr?

Ah, yeah. I guess this should target staging then, since those are all conditionals and patches for things we don't ship anymore. good point, will rebase to staging and submit a new PR.
