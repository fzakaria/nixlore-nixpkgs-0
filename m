From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.afdko: remove ~65 MB of unnecessary tests, cache and source code
Date: Tue, 07 Apr 2026 11:33:15 +0000
Message-ID: <507473.c4198644212@nixpkgs.nixlore.dev>
In-Reply-To: <507473@nixpkgs.nixlore.dev>
References: <507473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507473#issuecomment-4198644212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There setup.py is discovering to many files. I did not investigate this further as 5.0.0 is already out and they claim to fix/update there build system and I have some fait into that.
I also do not want to micro manage those files that are in sum pretty small and would just make this package even more complex.

On a second look the changelog does not seem that breaking, so maybe I just try an update in another PR but we can merge this in the meantime https://github.com/adobe-type-tools/afdko/blob/develop/NEWS.md#500-released-2026-03-22 .

I only discovered this as libreoffice 26 got many new dependencies, including this bigger one.
