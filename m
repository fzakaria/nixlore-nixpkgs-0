From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Tue, 07 Jul 2026 11:44:56 +0000
Message-ID: <538919.c4903406807@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919#issuecomment-4903406807
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests.pnpm.pnpm-fixup-state-db` is also failing because the test generates a hash based on `index.db`, but we know it's unstable. I'm updating the hash for now, but probably we should drop the test or change it to not rely on index.db. @Scrumplex what do you think?
