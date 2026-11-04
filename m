From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-unwrapped: Fix build on powerpc64-linux
Date: Wed, 04 Nov 2026 14:09:14 +0000
Message-ID: <579230.r5769709477@nixpkgs.nixlore.dev>
In-Reply-To: <579230@nixpkgs.nixlore.dev>
References: <579230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579230#pullrequestreview-5769709477
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems fine in principle, upstream diffs look simple enough. depending on whether you're in a rush, if you want to wait until next thursday, we'll get rust 1.100 which will obsolete both the first patch and the patching of the second. or im fine with just landing with this soon (though would prefer the vendored patch), and i/someone else will handle dropping the modifications during the 1.100 upgrade.

haven't tested yet (not that i expect any meaningful changes on platforms i have access to), will take a closer look later.
