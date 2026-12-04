From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: allow `makeHive` without pinning
Date: Fri, 04 Dec 2026 22:11:53 +0000
Message-ID: <597178.c7425646298@nixpkgs.nixlore.dev>
In-Reply-To: <597178@nixpkgs.nixlore.dev>
References: <597178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597178#issuecomment-7425646298
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think `pkgs.colmena.makeHive` makes more sense (i'll be updating the docs for 0.6.0 cut over soon) given that new comers might be confused about the `lib` naming

also its intended that `makeHive` is the only public api (at least for now)
