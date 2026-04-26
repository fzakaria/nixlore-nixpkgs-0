From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Sun, 26 Apr 2026 18:53:39 +0000
Message-ID: <504779.r4177302009@nixpkgs.nixlore.dev>
In-Reply-To: <504779@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#pullrequestreview-4177302009
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to add the frontend, server and electron app as separate packages.

For one this would make it much easier to build the individual components. Also this would make it possible to deploy the server separately.

You can choose one of the three as the *base* package and inherit its `src` and most of its `meta` attributes.

As everything kinda hinges on the server, I'd personally think that it should be the *base* package.
