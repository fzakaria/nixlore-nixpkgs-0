From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.tinycc-{mes,musl*}: Fix broken fetches
Date: Thu, 22 Oct 2026 17:59:24 +0000
Message-ID: <576526.r5618623921@nixpkgs.nixlore.dev>
In-Reply-To: <576526@nixpkgs.nixlore.dev>
References: <576526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576526#pullrequestreview-5618623921
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

would be nice to source from an official mirror, but i don't think we have that option.

debian sources from https://download.savannah.gnu.org/releases/tinycc/ ; gentoo & guix as well for some code paths. but that has only the releases, which are fairly stale by now.

the `tinycc` GitHub org is at least operated by a contributer to the repo.or.cz source, so i think it's an acceptable stop gap at the least.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
