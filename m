From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: Remove usage of AUR from packages marked as secure
Date: Tue, 18 Aug 2026 10:50:33 +0000
Message-ID: <549179.c5327130186@nixpkgs.nixlore.dev>
In-Reply-To: <549179@nixpkgs.nixlore.dev>
References: <549179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549179#issuecomment-5327130186
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't marking these packages as insecure miss the point of the insecure bit?

There is an insane number of packages in nixpkgs fetching from all kinds of
sources and it's fair to assume not every author takes care of account or git
server security. A random piece of software hosted on GitHub could just as well
be compromised by the author falling for a phishing attempt or handing out
commit access to the wrong people. And I'm sure we can picture a scenario where
a self-hosted git forge is not properly taken care of and exploited.

These security issues are unrelated to the software itself though, and if there
is nothing wrong with the current version of the package, as hashed, it seems
misleading to mark it as insecure.
