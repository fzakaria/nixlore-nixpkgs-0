From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sun, 06 Dec 2026 16:36:20 +0000
Message-ID: <598096.c7460871252@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7460871252
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re ring/aws-lc being forks of boring: yes, both are forks from boringssl, which is itself a fork of openssl. That itself isn't immediately awful (though that does introduce some potential for symbol collisions and such headache), but i tend to be a little skeptical each time yet another oblivious dev thinks they should hand-roll crypto (that includes forking a massive code base). If the security updates happen and are reasonably quick and make sense, i won't immediately object, but i will always be reserved.
