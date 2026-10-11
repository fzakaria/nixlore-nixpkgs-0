From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: transition away from unittestFlagsArray
Date: Sun, 11 Oct 2026 01:44:00 +0000
Message-ID: <572090.r5480958027@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090#pullrequestreview-5480958027
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for cleaning them up!

I'm re-implementing PR #525430 for both `python3 -m unittest discover` and plain `python3 -m unittest`.
If apllied, most of the `unittestFlags` will be replaced by structural attributes.
Cleaning up `unittestFlagsArray` would help automate the migration. (Not sure if automation is possible, but worth trying.)

I personally prefer joining flags with their option arguments for easier filtering, but that can be addressed during the follow-up migration, so that won't be a blocker.
