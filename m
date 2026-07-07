From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Tue, 07 Jul 2026 11:40:48 +0000
Message-ID: <538919.c4903371847@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919#issuecomment-4903371847
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to staging-next to fix the conflitct with `sparkle`, regenerated the hash.

Should we also migrate `fetchertVersion` 3 to 4 on master to avoid further conflicts with hash changes coming from package updates?
