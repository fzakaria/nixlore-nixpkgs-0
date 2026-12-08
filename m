From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: mitigate the change of pname/version special value
Date: Tue, 08 Dec 2026 15:21:23 +0000
Message-ID: <458150.c7521595621@nixpkgs.nixlore.dev>
In-Reply-To: <458150@nixpkgs.nixlore.dev>
References: <458150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458150#issuecomment-7521595621
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think everyone downstream must (a) still be using a Nixpkgs release that predates #455994 and therefore is unsupported, (b) have applied a workaround at the point they upgraded to a release that included #455994, or (c) be entirely unaffected by this problem.

On that basis, I propose closing this PR without merging it, since the problem no longer impacts any supported Nixpkgs release.  It might have been beneficial to merge earlier to avoid back-compatibility issues, but anyone affected will already have been forced to work around them to stay on a supported release.
