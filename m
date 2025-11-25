From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] asciidoctor-with-extensions: 2.0.23 -> 2.0.26
Date: Tue, 25 Nov 2025 07:45:40 +0000
Message-ID: <464714.c3574173283@nixpkgs.nixlore.dev>
In-Reply-To: <464714@nixpkgs.nixlore.dev>
References: <464714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464714#issuecomment-3574173283
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm interesting... In 18d2b60f013b I removed the `asciidoctor-mathematical` extension from this package, because it failed to build. It seems this commit wasn't cherry picked into 25.05, and that's why the bot is asking for our attention. I tried to re-add this extension to the `Gemfile` on the `master` branch and ran `bundle`, and I got errors related to a missing C compiler. It is surprising because I hadn't had those errors in the past when I removed the `asciidoctor-mathematical` extension.

Anyway, I was wondering if you happen to have an idea as to why the extension is acting so different on this release branch and the master branch.

Also I was wondering why do you make an effort for the 25.05 release when soon it will become obsolete in favor of 25.11.
