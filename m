From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Wed, 24 Jun 2026 17:28:21 +0000
Message-ID: <533376.c4791948962@nixpkgs.nixlore.dev>
In-Reply-To: <533376@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#issuecomment-4791948962
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing!

> I'd like to try to lower this regression, as CI runs on every single PR.

So long as total CI time (prepare → unlock) is in the same ballpark (minutes), I don't see `eval` being slower as a hard blocker.

Reducing the performance hit would be nice, of course, but it could be done in a follow-up if needed.
