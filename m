From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscan: init at 0.2.0
Date: Mon, 29 Sep 2025 04:30:19 +0000
Message-ID: <447054.c3344823974@nixpkgs.nixlore.dev>
In-Reply-To: <447054@nixpkgs.nixlore.dev>
References: <447054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447054#issuecomment-3344823974
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll have to check the deps that are built to ensure Cargo doesn't duplicate it if features don't unify correctly, as it may try to build it with `vendor` and `novendor` since they aren't purely additive. That would require slightly more patching but not much.
