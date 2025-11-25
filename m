From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: verify and delete in postFetch
Date: Tue, 25 Nov 2025 17:35:47 +0000
Message-ID: <458193.c3576777344@nixpkgs.nixlore.dev>
In-Reply-To: <458193@nixpkgs.nixlore.dev>
References: <458193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458193#issuecomment-3576777344
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure where to ask, but `tests.fetchtorrent` is now frequently starting (darwin) jobs that run for 12 hours each before timing out, which... you know, it takes up the builder slots without doing anything useful apparently. Example: https://hydra.nixos.org/build/312829800 (and many more various runs)

I opened the following PR to not run these tests on Hydra.

- https://github.com/NixOS/nixpkgs/pull/464999
