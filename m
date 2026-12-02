From: "GideonBear" <GideonBear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: change source to use new supported fork
Date: Wed, 02 Dec 2026 09:04:51 +0000
Message-ID: <594969.c7340345318@nixpkgs.nixlore.dev>
In-Reply-To: <594969@nixpkgs.nixlore.dev>
References: <594969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594969#issuecomment-7340345318
X-GitHub-Login: GideonBear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With all respect to you and the fork's author, and knowing nothing about how nixpkgs operates, I think *replacing* the package with a literal week-old fork is absurd. That means everyone that installs/installed `rbw` automatically gets the fork, where the guarantees (stability, security, vibecodedness) might have been changed substantially.
This might be a good step to take eventually when a fork is established and properly maintained (although still then I would be wary, but that depends on what nixpkgs wants), but I don't think it makes much sense to swap out the package with a fork in this stage.
