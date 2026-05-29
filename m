From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-path-of-building: 0.2.17 -> 0.2.18
Date: Fri, 29 May 2026 17:47:01 +0000
Message-ID: <525655.c4578130418@nixpkgs.nixlore.dev>
In-Reply-To: <525655@nixpkgs.nixlore.dev>
References: <525655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525655#issuecomment-4578130418
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 should we backport this? Or do we expect people to just override if they need this version?

I am using
`inputs.nixpkgs-master.legacyPackages.${pkgs.stdenv.hostPlatform.system}.rusty-path-of-building' 
but not sure how we wanna handle this for most people
