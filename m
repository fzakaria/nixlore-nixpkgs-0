From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gram: 2.1.0 -> 2.1.2
Date: Sun, 24 May 2026 16:03:23 +0000
Message-ID: <523653.r4353081438@nixpkgs.nixlore.dev>
In-Reply-To: <523653@nixpkgs.nixlore.dev>
References: <523653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523653#pullrequestreview-4353081438
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've been running gram 2.1.2 with these exact source and cargo vendor hashes and the editor is working great for me, especially with the [AltGr issue](https://codeberg.org/GramEditor/gram/issues/307) having been fixed by this release for me (German keyboard layout with AltGr). I've tested this version in a repo using LSP features.
_I did not test the remote server._

I didn't build from this exact commit (I built with the version bump on top of 233629d02ad16cf8984059e807f8977dd98fe536, since I built around the time the original 2.1.0 PR was just merged and was intending to create an update PR later myself), but given the identical input hashes this PR should work just as well.

Reviewed-by: hcsch <hcsch@users.noreply.github.com>
