From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pychess: ModuleNotFoundError: No module named 'telnetlib'
Date: Thu, 11 Sep 2025 18:13:43 +0000
Message-ID: <442080.c3282129130@nixpkgs.nixlore.dev>
In-Reply-To: <442080@nixpkgs.nixlore.dev>
References: <442080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442080#issuecomment-3282129130
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an [upstream issue](https://github.com/pychess/pychess/issues/2299) related to this. It also discusses the option to build from source as apparently upstream has fixed on it `master` but the relevant changes have not yet been included in a release. As far as I can tell there are two viable options,

1. Stick with 1.0.5. and pin to Python 3.12
2. Switch to build from `master`

The first option is likely the best for the short term while we await a new release. Upstream appears to be active so a request for a new release (with the changes for 3.13+) might be a good idea.
