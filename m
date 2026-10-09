From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.pyoxipng
Date: Fri, 09 Oct 2026 14:30:34 +0000
Message-ID: <571539.c6082972267@nixpkgs.nixlore.dev>
In-Reply-To: <571539@nixpkgs.nixlore.dev>
References: <571539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571539#issuecomment-6082972267
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an issue in upstream: https://github.com/nfrasser/pyoxipng/issues/25. Probably due to gcc being updated in nixpkgs? As there hasn't been any update to the package recently. 

In smoked-salmon I also see that the pyoxipng dependency is made conditional on the python version. Maybe if we bump smoked-salmon to the latest version pyoxipng is not necessary anymore. I'll give it a try.
