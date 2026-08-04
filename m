From: "Xantibody" <Xantibody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obsidian
Date: Tue, 04 Aug 2026 03:54:55 +0000
Message-ID: <548445.c5174416199@nixpkgs.nixlore.dev>
In-Reply-To: <548445@nixpkgs.nixlore.dev>
References: <548445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548445#issuecomment-5174416199
X-GitHub-Login: Xantibody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the slow reply — I got tied up and only just caught up on this.

Thanks a lot for the quick turnaround: @Prince213 for the fix in #548462, and
@w-lfchen for triaging it and reviewing.

I also like the merged approach better than what I proposed. Dropping
`sourceRoot` altogether and copying `${appname}.app` in `installPhase` leaves
neither a glob nor a version/arch string in the expression, so there is nothing
left to re-break on the next release.

Thanks again for handling this so quickly!
