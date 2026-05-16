From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marimo: 0.21.1 -> 0.23.4
Date: Sat, 16 May 2026 19:42:46 +0000
Message-ID: <511368.c4467920131@nixpkgs.nixlore.dev>
In-Reply-To: <511368@nixpkgs.nixlore.dev>
References: <511368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511368#issuecomment-4467920131
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your commit messages do not pass the requirements for merging; please edit your commit messages to follow the linked guidelines and then force-push. (Also, something that passed the tests but should not have is the fact that you have a 21.1 -> 23.1 (which updates as noted) AND a 21.1 -> 23.4 commit (which actually updates 23.1 -> 23.4); you should undo all of these commits, make a single commit which updates from 21.1 to latest.)
```
 Error: Commit e2dd21b54cc4b6c397d8c24774c49b04adab127a's message's subject ("Add pyzmq to Python module dependencies") was detected as not meeting our guidelines because it does not contain a colon followed by a whitespace. There are likely other issues as well.
Commit 4dc700a449c8657939a4ed122e159973de3a1130's message's subject ("marimo: 0.21.1 -> 0.23.4") passed our automated checks!
Commit 3d71989d362ab3a8d30bc92d14dea5edba365d39's message's subject ("marimo: 0.21.1 -> 0.23.1") passed our automated checks!
Error: Please review the guidelines at <https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions>, as well as the applicable area-specific guidelines linked there.
Error: Committers: merging is discouraged.
```
While you're at it, it'd be nice if you changed the original commit to target `23.6` which now exists.
