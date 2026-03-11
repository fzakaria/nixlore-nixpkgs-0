From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcc: turn off executable stack
Date: Wed, 11 Mar 2026 15:36:43 +0000
Message-ID: <497678.c4040097388@nixpkgs.nixlore.dev>
In-Reply-To: <497678@nixpkgs.nixlore.dev>
References: <497678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497678#issuecomment-4040097388
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The release note said that You should add LDFLAGS to your packaging, not to libgcc.~~
Perhaps packages under pkgsLLVM ~~require a different approach to load libgcc~~ use libgcc built in a different way. It appears this PR may not need to target staging.
