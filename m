From: "SpoonWasAlreadyTaken" <SpoonWasAlreadyTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtexprintf: init at 1.31
Date: Fri, 13 Nov 2026 17:43:13 +0000
Message-ID: <524905.c6860486671@nixpkgs.nixlore.dev>
In-Reply-To: <524905@nixpkgs.nixlore.dev>
References: <524905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524905#issuecomment-6860486671
X-GitHub-Login: SpoonWasAlreadyTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two OfBorg jobs stuck for 5 months. Seem to be stuck due to this "error: Cannot nix-instantiate `libtexprintf.passthru.tests` because: error: attribute 'tests' in selection path 'libtexprintf.passthru.tests' not found"

The package does not define any tests so it gets infinitely stuck. This needs to be fixed before the OfBorg tests can pass and it can be merged.

Could someone investigate this issue such?
