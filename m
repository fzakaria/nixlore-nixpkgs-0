From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport 26.05] tesseract: 5.5.2 -> 5.5.3
Date: Sat, 10 Oct 2026 18:12:59 +0000
Message-ID: <552705.c6100647309@nixpkgs.nixlore.dev>
In-Reply-To: <552705@nixpkgs.nixlore.dev>
References: <552705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552705#issuecomment-6100647309
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be all transitive or existing failures or non reproducible:
https://hydra.nixos.org/build/348191313
https://hydra.nixos.org/build/348461271

The other tests work locally on newest release retry, so seems to be flaky tests.
