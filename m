From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.krohnkite: moved to codeberg.org
Date: Mon, 15 Dec 2025 13:35:48 +0000
Message-ID: <471015.c3655689058@nixpkgs.nixlore.dev>
In-Reply-To: <471015@nixpkgs.nixlore.dev>
References: <471015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471015#issuecomment-3655689058
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the kwin dependency should be needed after all?

Yeh kwin is needed as a build dep, otherwise kpackage doesn't recognise it as a valid format. This only affects hydra build times as there are no runtime deps for krohnkite, its just a script file. 

Not sure why the build failure shows as a neutral check, should be failed check i would think

You can get away without building locally if you're only making metadata changes but if you're changing deps you should really be testing locally before opening a PR....
