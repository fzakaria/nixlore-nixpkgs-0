From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: fix build on darwin
Date: Wed, 01 Apr 2026 08:24:20 +0000
Message-ID: <502919.c4168394608@nixpkgs.nixlore.dev>
In-Reply-To: <502919@nixpkgs.nixlore.dev>
References: <502919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502919#issuecomment-4168394608
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, somehow I did not notice this one, I reviewed https://github.com/NixOS/nixpkgs/pull/503001 where I thought it would be better to avoid the rebuilds on Linux (since the patch doesn’t affect builds for Linux), but I have no strong opinion.

The two PRs do get a different hash for the patch but maybe that’s due to the `?full_index=1` difference?
