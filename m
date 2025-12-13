From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Sat, 13 Dec 2025 21:44:07 +0000
Message-ID: <466331.c3649839659@nixpkgs.nixlore.dev>
In-Reply-To: <466331@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#issuecomment-3649839659
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMK we can also drop the old packages now and throw a message where they can be found now. This is unstable, there is no reason to keep upstream unmaintained packages for another year. In that case a release note would be good tho.

The more interesting question is what to do with 25.11. I think the best solution would be to use the current state of this PR for that. Then we still offer supported versions to our users without forcing them to move.

I haven't yet tested this PR, but the changes in itself look good.
