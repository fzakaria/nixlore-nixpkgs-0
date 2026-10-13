From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Tue, 13 Oct 2026 13:13:15 +0000
Message-ID: <573155.c6146359820@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6146359820
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, this needed a few more iterations :sweat_smile: Turns out that some eggs' tests expect the source directory to also contain the built artifacts still. Solved this via multiple outputs now, hope it makes sense! Oh yeah, for some reason, `s48-modules`' tests don't pass anymore now but [they also don't in salmonella with the same error](http://salmonella-linux-x86.call-cc.org/chicken-5/clang/linux/x86/2026/10/11/salmonella-report/test/s48-modules.html) so there's that :shrug:
