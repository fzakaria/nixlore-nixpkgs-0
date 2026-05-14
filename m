From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quota-tracker: init at 0.1.35
Date: Thu, 14 May 2026 18:47:18 +0000
Message-ID: <520142.r4292449519@nixpkgs.nixlore.dev>
In-Reply-To: <520142@nixpkgs.nixlore.dev>
References: <520142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142#pullrequestreview-4292449519
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm pretty sure you can also do away with the let .. in and use finalAttrs + passthru maybe for the frontend derivation? makes it a lot more override friendly but im not entirely sure if thats idiomatic or a good idea lol
