From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Wed, 11 Nov 2026 19:16:49 +0000
Message-ID: <586468.c6805030669@nixpkgs.nixlore.dev>
In-Reply-To: <586468@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#issuecomment-6805030669
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it only the test that is affected, or will the issue show itself during normal usage?

From what I can tell the component is actually fixed.
see: https://github.com/robotframework/robotframework/issues/5825
(This is the same commit used in the https://github.com/NixOS/nixpkgs/pull/585436 patch)

I'm actually a bit confused as to why the test is still failing
