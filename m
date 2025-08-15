From: "mario-goulart" <mario-goulart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages.chickenEggs: Adapt update script to infrastructure changes
Date: Fri, 15 Aug 2025 17:12:30 +0000
Message-ID: <433457.c3192219688@nixpkgs.nixlore.dev>
In-Reply-To: <433457@nixpkgs.nixlore.dev>
References: <433457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433457#issuecomment-3192219688
X-GitHub-Login: mario-goulart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we wait a little bit with this? This index file seems like a temporary solution from them. I am aware of this infrastructure change and for the last update I could successfully use a local copy of `git clone --depth 2 git://code.call-cc.org/eggs-5-latest`. But I did not want to commit this because this transmission is unencrypted.
> 
> Maybe the CHICKEN team will move to another code forge to mitigate this temporary problem, then the old code would still work normally again. We can of course already run another update and deal with the `srfi-4` issue that you mentioned.

Hi.  I maintain the index file and the generation of egg tarballs.  They have been available for years now and are not a temporary solution.
