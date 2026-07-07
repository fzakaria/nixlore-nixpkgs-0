From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Tue, 07 Jul 2026 11:53:36 +0000
Message-ID: <538919.c4903475645@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919#issuecomment-4903475645
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we also migrate `fetchertVersion` 3 to 4 on master to avoid further conflicts with hash changes coming from package updates?

We'll merge staging-next into master shortly. This is the primary blocker.
