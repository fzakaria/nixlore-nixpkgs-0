From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homarr: init at 1.31.0
Date: Sat, 23 Aug 2025 20:19:43 +0000
Message-ID: <430235.c3217343374@nixpkgs.nixlore.dev>
In-Reply-To: <430235@nixpkgs.nixlore.dev>
References: <430235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430235#issuecomment-3217343374
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after wresting with trying to contribute upstream to homarr it apparent:
1. they don't want to support or really enable bare metal, they'll grudgingly support it but after my initial conversation I couldn't get traction for reviews.
2. the app is very entwined in being deployed within docker, so much to patch/change to get it to work outside of docker
3. This isn't worth my time. I'll leave this PR if anyone wants to take it across the finish line but I don't think that, given the state of how homarr is written, you probably should.

This is not an indictment of Homrr, it's just how they have decided to develop, package, deploy, and support their users. Software looks nice and has a friendly community.
