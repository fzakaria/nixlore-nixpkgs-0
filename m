From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeffects: override speexdsp to disable fftw in build
Date: Mon, 20 Apr 2026 19:43:23 +0000
Message-ID: <511820.c4283770449@nixpkgs.nixlore.dev>
In-Reply-To: <511820@nixpkgs.nixlore.dev>
References: <511820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511820#issuecomment-4283770449
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm the one who removed the override in the first place. I did this when refactoring the easyeffects package to account for the toolkit change, and while doing so, I also wanted to clean things that were no longer needed. I was not familiar with the fact that `fftw3` wasn't built in most repos, and it made sense to me do not needlessly override a dependency if we don't have to. 

SGTM if this fixes it for you, and sorry for re-introducing the crash in the first place.
