From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.img2pdf: skip tests broken by ImageMagick 7.1.2-5
Date: Tue, 07 Oct 2025 11:02:28 +0000
Message-ID: <449438.r3309593357@nixpkgs.nixlore.dev>
In-Reply-To: <449438@nixpkgs.nixlore.dev>
References: <449438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449438#pullrequestreview-3309593357
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yep, those are the two failing tests caused by my imagemagick update earlier. Sorry about that.

I ran the passthru tests on your branch and build is now green -- with these tests skipped.

Thank you for addressing this.

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
