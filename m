From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: graphical corruption on unstable
Date: Fri, 31 Jul 2026 01:20:28 +0000
Message-ID: <547568.c5138078519@nixpkgs.nixlore.dev>
In-Reply-To: <547568@nixpkgs.nixlore.dev>
References: <547568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547568#issuecomment-5138078519
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These red glyphs... And the fact it started with 153...

https://bugzilla.mozilla.org/show_bug.cgi?id=2049922 ? What if you set `gfx.webrender.compositor` to off?

(And if you are brave enough and have spare CPU cycles, you could try to rebuild firefox with https://hg-edge.mozilla.org/integration/autoland/rev/80a8346fd6aa reverted, since it was mentioned as the likely culprit in the mozilla bug report.)
