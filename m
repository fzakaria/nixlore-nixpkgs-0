From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] erlang: 29.1 -> 29.1.1, 28.5.0.6 -> 28.5.0.7, 27.3.4.17 -> 27.3.4.18
Date: Thu, 24 Sep 2026 16:43:29 +0000
Message-ID: <565953.c5818277929@nixpkgs.nixlore.dev>
In-Reply-To: <565953@nixpkgs.nixlore.dev>
References: <565953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565953#issuecomment-5818277929
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux manually built these:
beam29Packages.expert
beam29Packages.livebook
beam29Packages.rebar3
beam29Packages.ex_doc

the tests are likely failing because of the build environment. merging.
