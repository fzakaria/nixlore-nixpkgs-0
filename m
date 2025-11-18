From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: run nixDowloadDeps without configuration cache
Date: Tue, 18 Nov 2025 07:50:46 +0000
Message-ID: <455979.c3546001027@nixpkgs.nixlore.dev>
In-Reply-To: <455979@nixpkgs.nixlore.dev>
References: <455979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455979#issuecomment-3546001027
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @msgilligan, sorry for the delay. Thank you for running nixpkgs-review an this PR and sharing your thoughts about testing this change!

Unfortunately nix-pkgs-review won't test the the changes of this PR because they only apply when deps are regenerated for a gradle based module, not when the module is built. So I suspect the build failures that were reported to be unrelated to this change.

I agree it would be great to have more test coverage for this change. As far as I know we don't have that yet and I consider adding test coverage out of scope for a single line change.

Not sure how to move forward with this now.
