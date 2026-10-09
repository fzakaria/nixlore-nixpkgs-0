From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix build against CUDA 13.3+
Date: Fri, 09 Oct 2026 06:25:53 +0000
Message-ID: <568676.c6075614768@nixpkgs.nixlore.dev>
In-Reply-To: <568676@nixpkgs.nixlore.dev>
References: <568676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568676#issuecomment-6075614768
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the build still fails at a7868a727837f3c09cee2ce0ca671c76b1589fed, but passes at cb4ab4c3fbddbbb141b18ba4aa89d3526fc3bb78. I didn't bisect it, but apparently something between these two commits has fixed it.

Sorry for the PR noise, I should have tried with a more recent commit first! (But then again the patch still applied so not sure how it builds now even without the `#include`.)
