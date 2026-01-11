From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlTestHook: explicitly set encoding to UTF8
Date: Sun, 11 Jan 2026 17:04:18 +0000
Message-ID: <479043.c3735056152@nixpkgs.nixlore.dev>
In-Reply-To: <479043@nixpkgs.nixlore.dev>
References: <479043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479043#issuecomment-3735056152
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of them seem build failures looking at the logs, there is still quite some gcc15 fallout on master. I looked quickly at the fails and didn't see any obvious postgres fallout but it's quite hard to tell.

Edit: oh the dist packages. I really have no clue...

Maybe related to https://github.com/Mic92/nixpkgs-review/issues/484?
