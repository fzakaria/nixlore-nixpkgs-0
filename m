From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.quackosm: init at 0.8.2; python312Packages.{pyarrow-ops,parametrization,geohash}, geoarrow-c: init
Date: Thu, 25 Jul 2024 14:06:13 +0000
Message-ID: <328819.c2250412178@nixpkgs.nixlore.dev>
In-Reply-To: <328819@nixpkgs.nixlore.dev>
References: <328819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328819#issuecomment-2250412178
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaczeQ Thanks for this clarification

I am indeed using `pdm-backend`, so i believe this hook uses the `pdm.lock` file internally.
I must admit that the dependency tree is quite huge, especially in terms of newer packages, and i'm getting a bit lost :sweat_smile:

Seems like `srai` is used for testing tho, so i would be nice if we could have it, to validate all the tests.
However, I couldn't get `geoarrow-rs` to be packaged properly, as it create a derivation which is empty! Not sure what is happening tbh

Never heard about `pipgrip` but it looks like a really cool tool :o
