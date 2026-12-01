From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbigkit: Pin commit hashes from Arch Linux gitlab
Date: Tue, 01 Dec 2026 03:41:56 +0000
Message-ID: <595231.r6124743907@nixpkgs.nixlore.dev>
In-Reply-To: <595231@nixpkgs.nixlore.dev>
References: <595231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595231#pullrequestreview-6124743907
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks quite reasonable.

you're welcome to retarget this to the `master` branch. since these patches are FODs with the same output hash, this should cause no rebuilds.

(it seems like upstream also obsoleted this in the 2.2 release, so we should migrate to that at some point, probably, but this seems like a perfectly good change as it is right now.)

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
