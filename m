From: "Tyler-Hardin" <Tyler-Hardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.0.30 -> 1.1.4
Date: Sat, 02 Aug 2025 17:58:35 +0000
Message-ID: <425625.c3146643931@nixpkgs.nixlore.dev>
In-Reply-To: <425625@nixpkgs.nixlore.dev>
References: <425625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425625#issuecomment-3146643931
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gotcha, we're mostly waiting for tests to run on one of the darwin platforms. I don't own one, so I can't run it locally. It runs on Nix CI infra. I went thru this cycle once before while this PR was outstanding, but forgot to come back and fix the darwin tests, and ~5 new goose versions were released in the meantime.

There probably will be new darwin failures. So there will probably be one more cycle: fix darwin and wait for the tests to complete again (successfully this time, hopefully)
