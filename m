From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapraid: Cannot find smartctl
Date: Wed, 02 Sep 2026 07:00:13 +0000
Message-ID: <556499.c5505760554@nixpkgs.nixlore.dev>
In-Reply-To: <556499@nixpkgs.nixlore.dev>
References: <556499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556499#issuecomment-5505760554
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drnfc sheesh snapraid are hard-coding smartctl? the change is reasonable and could be directly added to the derivation of snapraid. could you open a PR for this change?
