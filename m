From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Tue, 24 Mar 2026 23:01:03 +0000
Message-ID: <492576.c4121968292@nixpkgs.nixlore.dev>
In-Reply-To: <492576@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#issuecomment-4121968292
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those remarks were just cosmetic changes and are non-blocking.
You are free to ignore them.

As someone who have been writing and reviewing hundreds of those python derivations multiple hours a day for the past few years, I do enjoy being able to pattern-match. This grants me some valuable efficiency. Also, I'm deeply convinced that homogeneity makes things easier for everybody.

The only comment that is not purely cosmetic is the one about patching the source code. This should go to `postPatch` even though it only affects tests.
Although for this very package it does not make a lot of difference, you do want patch failures to occur as soon as possible during the build.
