From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rstudio
Date: Sun, 25 Jan 2026 10:57:38 +0000
Message-ID: <475882.c3796434670@nixpkgs.nixlore.dev>
In-Reply-To: <475882@nixpkgs.nixlore.dev>
References: <475882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475882#issuecomment-3796434670
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any updates on this? 
> 
> It seems that even though nodejs has been pinned to nodejs_22, it still breaks with the same error.

I am not sure how you are consuming rstudio, but you're probably using an older nixpkgs revision still, where it is still broken.
Both the `master` branch and `nixpkgs-unstable` have it fixed, and the `release-25.11` branch never had the issue.

If you can't figure it out, please share how you are trying to use rstudio.
