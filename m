From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcey: init at 3.6.5
Date: Tue, 21 Apr 2026 10:04:10 +0000
Message-ID: <504862.c4287642659@nixpkgs.nixlore.dev>
In-Reply-To: <504862@nixpkgs.nixlore.dev>
References: <504862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504862#issuecomment-4287642659
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK final pass as far as i can tell. Code looks good, but the commits need to follow our [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) :). 
TLDR; you're going to need 2 commits, the first being `maintainers: add auscaster`, which adds your maintainer entry to the list. And the second being `sourcey: init at 3.3.10`, containing the rest. 

I promise i'm not just nitpicking, we need this for [automatic builds by CI](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). Thanks for sticking with this throughout the review process :)
